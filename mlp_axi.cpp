#include "mlp.h"

// AXI-Lite wrapper around MLP() for the Zynq-7000 PS (M_AXI_GP0).
//
// One-bit image interface: the 784 binarized pixels arrive packed in 25
// 32-bit AXI-Lite words (pixel j = img[j / 32] bit j % 32, see mlp_bin.h).
// Each bit becomes a fixed-point input of 1.0 or 0.0. The prediction y is a
// read-only register; start/done/idle (ap_ctrl_hs) share the same bundle.
//
// The wrapper is independent of the MLP architecture: the Tcl script picks
// which mlp*.cpp (design point) is linked in.
void mlp_axi(
	const ap_uint<32> img[IMG_WORDS],
	int *y
){
#pragma HLS INTERFACE mode=s_axilite port=img    bundle=CTRL
#pragma HLS INTERFACE mode=s_axilite port=y      bundle=CTRL
#pragma HLS INTERFACE mode=s_axilite port=return bundle=CTRL

	inp_arg X[IN_DIM];

	unpack_words: for (int w = 0; w < IMG_WORDS; w++) {
		ap_uint<32> word = img[w];
		unpack_bits: for (int b = 0; b < 32; b++) {
#pragma HLS PIPELINE II=1
			int j = w * 32 + b;
			if (j < IN_DIM)
				X[j] = word[b] ? inp_arg(1.0) : inp_arg(0.0);
		}
	}

	MLP(X, y);
}
