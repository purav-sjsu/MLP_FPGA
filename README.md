# CMPE 240 - Lab 6

A 784-25-10 MNIST classifier for the Zybo Z7-10 (xc7z010clg400-1).
The four designs are MLP1, MLP2, MLP3, and the experimental one-bit MLP.

## Project files

| Design | HLS source | ARM application | Platform XSA | Board output |
| --- | --- | --- | --- | --- |
| MLP1 | [mlp/mlp.cpp](mlp/mlp.cpp) | [vitis/mlp1/main.c](vitis/mlp1/main.c) | [artifacts/mlp1/design_1_wrapper.xsa](artifacts/mlp1/design_1_wrapper.xsa) | [results/mlp1/impl1uartlog.txt](results/mlp1/impl1uartlog.txt) |
| MLP2 | [mlp/mlp2.cpp](mlp/mlp2.cpp) | [vitis/mlp2_app/main.c](vitis/mlp2_app/main.c) | [artifacts/mlp2/design_1_wrapper.xsa](artifacts/mlp2/design_1_wrapper.xsa) | [results/mlp2/impl2uartlog.txt](results/mlp2/impl2uartlog.txt) |
| MLP3 | [mlp/mlp3.cpp](mlp/mlp3.cpp) | [vitis/mlp3_test/main.c](vitis/mlp3_test/main.c) | [artifacts/mlp3/mlp3_project7.xsa](artifacts/mlp3/mlp3_project7.xsa) | [results/mlp3/impl3uartlog.txt](results/mlp3/impl3uartlog.txt) |
| Experimental | [mlp/experimental/mlp.cpp](mlp/experimental/mlp.cpp) | [vitis/mlp_experimental_app/main.c](vitis/mlp_experimental_app/main.c) | [artifacts/experimental/design_1.xsa](artifacts/experimental/design_1.xsa) | [results/experimental/impl5uartlog.txt](results/experimental/impl5uartlog.txt) |

- [vitis/dataset.h](vitis/dataset.h) contains the shared 5,000-image board dataset.
  Add it to the selected application's include path. Use Vitis's generated linker script.
- `results/` contains UART captures and available C-simulation, utilization, and
  timing reports. Some logs contain multiple runs, including earlier 50 MHz runs.
- [mlp/README.md](mlp/README.md) gives the HLS and host simulation commands.
- `notebook/MLP_notebook.ipynb` contains training and weight/data export.
- `axi_interface/` contains the AXI wrappers. The separate
  [Bom Rev.2 snapshot](bom_rev2/README.md) uses its own software and pixel packing.

## Experimental implementation

The current experimental XSA (MLP4 in the report) requires the pixel-shift compensation in its matching
ARM application. It shifts the packed image left by one bit with carry between
words and waits for STATUS bit 2 to clear and return after START.
The corrected maximum initializer is `"0b10000.00000"`.
The matching core RTL and ROM files are in `mlp/experimental/rtl/`.


