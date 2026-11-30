#include "mlp.h"

// AXI-Lite wrapper around the baseline MLP for the Zynq-7000 PS (M_AXI_GP0).
// The input image X is mapped into the AXI-Lite address space (16-bit
// ap_fixed<16,2> elements, two per 32-bit word), y is a read-only register,
// and the block-level ap_ctrl_hs handshake (start/done/idle) is on the same
// bundle.
void mlp_axi(
	const inp_arg X[IN_DIM],
	int *y
){
#pragma HLS INTERFACE mode=s_axilite port=X      bundle=CTRL
#pragma HLS INTERFACE mode=s_axilite port=y      bundle=CTRL
#pragma HLS INTERFACE mode=s_axilite port=return bundle=CTRL

	MLP(X, y);
}
