#ifndef MLP_H
#define MLP_H

#include "ap_fixed.h"

#define IN_DIM 784
#define H_DIM 25
#define OUT_DIM 10

// typedef float inp_arg;
// typedef float acc_arg;
// typedef float w_arg;

typedef ap_fixed<16,2> inp_arg;
typedef ap_fixed<16,5> acc_arg;
typedef ap_fixed<16,4> w_arg;

void MLP(
	const inp_arg X[IN_DIM],
	int *y
);

// AXI-Lite top-level wrapper (mlp_axi.cpp) used for the Zynq deployment:
// one bit per pixel, 784 bits packed into IMG_WORDS (25) 32-bit registers
#include "ap_int.h"
#include "mlp_bin.h"

void mlp_axi(
	const ap_uint<32> img[IMG_WORDS],
	int *y
);

#endif // MLP_Hw