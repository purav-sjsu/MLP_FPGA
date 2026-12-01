# CMPE 240 - Lab 6: 

Accelerating an MNIST MLP
on the Zynq PL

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