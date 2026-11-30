# Baseline MLP with the 1-bit (25 x 32-bit AXI-Lite) wrapper, targeting the Zybo Z7-10 (Zynq-7010)
# Run: vitis-run --mode hls --tcl mlp_axi_run_hls.tcl
open_component -reset mlp_axi_component -flow_target vivado

add_files mlp_axi.cpp
add_files mlp.cpp
add_files mlp.h
add_files mlp_bin.h
add_files activation.cpp
add_files activation.h
add_files weights.h

add_files -tb tb_mlp.cpp -cflags "-DUSE_AXI_TOP"
add_files -tb input.csv
add_files -tb truth.csv

set_top mlp_axi

# Zybo Z7-10
set_part {xc7z010clg400-1}

# 100 MHz, matches PS7 FCLK_CLK0 in the block design
create_clock -period 10

# 1 = csim+csynth, 2 = +cosim, 3 = +cosim+IP export (default)
set hls_exec 3

# C simulation over all 5000 test images (binarized, same packing as the ARM app)
csim_design

csynth_design

if {$hls_exec >= 2} {
  # RTL co-simulation on a few images (full 5000 is very slow)
  cosim_design -argv "2"
}

if {$hls_exec >= 3} {
  # Package as a Vivado IP (consumed by vivado/build_bd.tcl)
  export_design -format ip_catalog -output mlp_axi_ip.zip
}

exit
