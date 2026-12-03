

proc generate {drv_handle} {
	xdefine_include_file $drv_handle "xparameters.h" "mlp2_bom_rev2" "NUM_INSTANCES" "DEVICE_ID"  "C_S00_AXI_BASEADDR" "C_S00_AXI_HIGHADDR"
}
