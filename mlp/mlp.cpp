#include "mlp.h"
#include "weights.h"
#include "activation.h"

void MLP(
	const inp_arg X[IN_DIM],
	int *y
){

	// Layer 1
	NL_out_arg_t L1_out[H_DIM];
	const w_arg *w1 = &L1[0][0];
	int w_idx = 0;
	mlp_l1_loop1: for (size_t i = 0; i < H_DIM; i++){
		acc_arg acc = 0;
		mlp_l1_loop2: for (size_t j = 0; j < IN_DIM; j++){
#pragma HLS PIPELINE II=1
			acc += X[j] * w1[w_idx];
			w_idx++;
		}
		acc += w1[w_idx];
		w_idx++;
		Activation(SIGMOID, coeff, acc, &L1_out[i]);
	}

	// Layer 2
	NL_out_arg_t L2_out[OUT_DIM];
	const w_arg *w2 = &L2[0][0];
	w_idx = 0;
	mlp_l2_loop1: for (size_t i = 0; i < OUT_DIM; i++){
		acc_arg acc = 0;
		mlp_l2_loop2: for (size_t j = 0; j < H_DIM; j++){
#pragma HLS PIPELINE II=1
			acc += L1_out[j] * w2[w_idx];
			w_idx++;
		}
		acc += w2[w_idx];
		w_idx++;
		Activation(SIGMOID, coeff, acc, &L2_out[i]);
	}

	// Predicted number
	NL_out_arg_t max = -1;
	int pred = -1;
	mlp_out_loop: for (size_t i = 0; i < OUT_DIM; i++){
		if (L2_out[i] > max){
			max = L2_out[i];
			pred = i;
		} 
	}
	
	*y = pred;
}