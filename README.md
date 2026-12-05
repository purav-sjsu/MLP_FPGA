# CMPE 240 - Lab 6

## Bom Rev.2 review branch

The Bom-derived 784-port wrapper, matching core, PS7 block design, software
smoke test, reproduction scripts and validation notes are in
[`bom_rev2/README.md`](bom_rev2/README.md). This is a review snapshot; the root
ap_memory implementation below is retained for comparison. Their pixel bit
order and status registers differ. Do not mix the two implementations.

Accelerating an MNIST MLP on the Zynq PL

## Setup for Baseline Implementation

This implements mlp.cpp on the fpga. You can follow it for the other solutions

### Run HLS
- After running HLS synthesis in Vitis using the tcl file (see README.md in mlp/)
- Save the zip file outputs -> implementation -> ip directory to the gdrive (you'll need the files inside in the vivado step)

### Vivado
- In vivido, create IP (follow the lecture video)
- Create AXI IP with 25 32bit registers
- Add the file in axi_interface in the created axi verilog file
- upload all files from ip/ and verilog/ into sources in vivado
- run synthesis
- create block design
	- add zynq and mlp ip
- Create hdl wrapper on block design and set as top
- run implementation
- generate bitstream
- export xsa file with bitstream
- make a note of the base address usually 0x43C0_0000

Important:
- Please upload the generated xsa and ip zip file in google drive under build_files
- This way we can share generated xsa files to run on the fpga
- First MLP solution is under MLP/ then second is MLP_1/

### Running it on the fpga
- In Vitis
- use the xsa file generated in vivado as a platform
- create empty embedded application using main.c file in vivado/ as a source. 
- Make sure the dataset.h file in vivado/ is also in the same directory as the main.c file
- You can generate the dataset.h file from scripts/ if it doesnt exist
- build
- connect fpga over jtag and run
