#include <cstddef>
#include "mlp.h"
#include "weights.h"
#include "activation.h"

void MLP(
	const inp_arg X[IN_DIM],
	int *y
){
#pragma HLS ARRAY_PARTITION variable=X dim=1 factor=7 type=cyclic
#pragma HLS ARRAY_PARTITION variable=L1 dim=2 factor=7 type=cyclic
	// Layer 1
	NL_out_arg_t L1_out[H_DIM];
	mlp_l1_loop1: for (std::size_t i = 0; i < H_DIM; i++){
		acc_arg acc = L1[i][IN_DIM]; // bias term
		mlp_l1_loop2: for (std::size_t j = 0; j < IN_DIM; j += 7){
#pragma HLS PIPELINE II=1
			acc_arg sum = 0;
			mlp_l1_loop3: for (std::size_t k = 0; k < 7; k++){
#pragma HLS UNROLL
				sum += X[j + k] * L1[i][j + k];
			}
			acc += sum;
		}
		Activation(SIGMOID, coeff, acc, &L1_out[i]);
	}

	// Layer 2
	NL_out_arg_t L2_out[OUT_DIM];
	mlp_l2_loop1: for (std::size_t i = 0; i < OUT_DIM; i++){
#pragma HLS PIPELINE II=1
		acc_arg acc = L2[i][H_DIM]; // bias
		mlp_l2_loop2: for (std::size_t j = 0; j < H_DIM; j++){
			acc += L1_out[j] * L2[i][j];
		}
		Activation(SIGMOID, coeff, acc, &L2_out[i]);
	}

	// Predicted number
	NL_out_arg_t max = -1;
	int pred = -1;
	mlp_out_loop: for (std::size_t i = 0; i < OUT_DIM; i++){
		if (L2_out[i] > max){
			max = L2_out[i];
			pred = i;
		} 
	}
	
	*y = pred;
}
