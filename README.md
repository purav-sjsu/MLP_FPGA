# CMPE 214 - Lab 4: Training and Implementing a MLP in FPGA Hardware

Name: Purav Parab

ID: 011166389

## Setup

### Run tcl file

1. For mlp1
	```
	vitis-run --mode hls --tcl mlp1_run_hls.tcl
	```

2. For mlp2
	```
	vitis-run --mode hls --tcl mlp2_run_hls.tcl
	```

3. For mlp3
	```
	vitis-run --mode hls --tcl mlp3_run_hls.tcl
	```

4. For activation
	```
	vitis-run --mode hls --tcl activation_solution/run_hls.tcl
	```

### Jupyter Notebook

Model training, weight and test data export was done on `MLP_notebook.ipynb".

## Part (c)/(d): Zynq-7000 deployment (Zybo Z7-10)

The baseline `MLP()` (`mlp.cpp`, unchanged) is wrapped by `mlp_axi()` (`mlp_axi.cpp`) with the **one-bit image
interface**: the ARM binarizes each grayscale pixel (`pixel >= 128/255` -> 1) and packs the 784 bits into
**25 x 32-bit AXI-Lite registers** (pixel *j* -> word *j*/32, bit *j*%32). The IP turns each bit into a fixed-point 1.0 or
0.0. The threshold and packing live in one header, `mlp_bin.h`, used by both the HLS testbench and the ARM app, so
C-simulation and board inputs are identical. The registers, the result `y` and start/done control share one AXI-Lite
slave (`s_axi_CTRL`), driven by the PS7 over `M_AXI_GP0` at 100 MHz (FCLK_CLK0).

Run everything from the repo root, in this order:

1. **HLS: csim, synthesis, cosim, IP export** (target `xc7z010clg400-1`, 10 ns clock)
	```
	vitis-run --mode hls --tcl mlp_axi_run_hls.tcl
	```
	Produces `mlp_axi_component/` (logs, `csynth` and `cosim` reports) and the IP (`mlp_axi_ip.zip`).

2. **Vivado block design → bitstream → XSA**
	```
	vivado -mode batch -source vivado/build_bd.tcl
	```
	Needs the Digilent board files: copy `board_files/zybo-z7-10` from
	https://github.com/Digilent/vivado-boards into `<Vivado install>/data/boards/board_files/`
	(or `set_param board.repoPaths` to it). Outputs `vivado/mlp_system.xsa`, `vivado/timing_summary.rpt`, `vivado/utilization.rpt`.
	Open `vivado/mlp_system/mlp_system.xpr` in the GUI to view/screenshot the block design.

3. **Test data for the ARM app** (all 5000 labeled grayscale images as uint8, ~3.9 MB; binarized on the ARM at run time;
	pass a number for fewer)
	```
	python3 scripts/gen_test_data.py        # or: python3 scripts/gen_test_data.py 1000
	```

4. **Vitis 2025.2 bare-metal app**
	```
	vitis -s vitis/build_app.py
	```
	Creates `vitis/workspace/` (platform `mlp_platform`, app `mlp_app`). The workspace can also be opened in the
	Vitis IDE: `vitis -w vitis/workspace`.

5. **Run on the board (part d)**: set the Zybo boot jumper to JTAG, connect USB (PROG/UART), open a serial terminal
	at 115200 8N1, then in the Vitis IDE select `mlp_app` → Run (programs the bitstream, runs ps7_init, downloads the ELF).
	The UART prints the first predictions, then the number of images tested, accuracy, and time per image.
	The accuracy should match the step 1 C-simulation accuracy, since both binarize and pack with `mlp_bin.h`.
