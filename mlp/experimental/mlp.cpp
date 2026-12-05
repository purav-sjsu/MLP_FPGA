#include "mlp.h"
#include "weights.h"

typedef ap_ufixed<3,0> NL_out_arg_t;

const ap_fixed<10,2> sigmoid_coeff[3] = { 0.50548498, 0.25716315, -0.03532942 };
//const w_arg sigmoid_coeff[3] = { 0.50548498, 0.25716315, -0.03532942 };
static void sigmoid(acc_arg in, NL_out_arg_t *out)
{
	acc_arg abs_x = (in < 0) ? (acc_arg)-in : (acc_arg)in;
	//ap_fixed<16, 4> y_ = sigmoid_coeff[0] + sigmoid_coeff[1] * abs_x + sigmoid_coeff[2] * abs_x * abs_x;
	NL_out_arg_t y_ = sigmoid_coeff[0] + sigmoid_coeff[1] * abs_x + sigmoid_coeff[2] * abs_x * abs_x;

	if (abs_x >= 4)
		y_ = ~(NL_out_arg_t)0;

	if (in < 0)
		y_ = 1 - y_;
	
	*out = y_; //== 1 ? ~(NL_out_arg_t)0 : (NL_out_arg_t)y_;
}

void MLP(
	const inp_arg X[IN_DIM],
	int *y
){

	// Layer 1
	NL_out_arg_t L1_out[H_DIM];
	const w_arg *w1 = &L1[0][0];
	int w_idx = 0;
	mlp_l1_loop1: for (int i = 0; i < H_DIM; i++){
		acc_arg acc = 0;
		mlp_l1_loop2: for (int j = 0; j < IN_DIM; j++){
#pragma HLS PIPELINE II=1
			acc += X[j] * w1[w_idx];
			w_idx++;
		}
		acc += w1[w_idx];
		w_idx++;
		sigmoid(acc, &L1_out[i]);
	}

	// for (int i = 0; i < H_DIM; i++)
	// {
	// 	printf("%.3f ", (float)(L1_out[i]));
	// }

	// Layer 2
	//NL_out_arg_t L2_out[OUT_DIM];
	acc_arg L2_out[OUT_DIM];
	const w_arg *w2 = &L2[0][0];
	w_idx = 0;
	mlp_l2_loop1: for (int i = 0; i < OUT_DIM; i++){
		acc_arg acc = 0, temp;
		mlp_l2_loop2: for (int j = 0; j < H_DIM; j++){
#pragma HLS PIPELINE II=1
			acc += L1_out[j] * w2[w_idx];
			w_idx++;
		}
		acc += w2[w_idx];
		w_idx++;
		//Activation(SIGMOID, coeff, acc, &L2_out[i]);
		L2_out[i] = acc;
	}

	// Predicted number
	//NL_out_arg_t max = 0;
	acc_arg max = "0b10000.00000";  // min for acc_arg
	int pred = -1;
	mlp_out_loop: for (int i = 0; i < OUT_DIM; i++){
		if (L2_out[i] > max){
			max = L2_out[i];
			pred = i;
		} 
	}
	
	*y = pred;
}