# MLP HLS sources

MLP1, MLP2, and MLP3 use the shared types, activation code, weights, and data in
this directory. Run the corresponding command from this directory in a Vitis
command environment.

```text
vitis-run --mode hls --tcl mlp1_run_hls.tcl
vitis-run --mode hls --tcl mlp2_run_hls.tcl
vitis-run --mode hls --tcl mlp3_run_hls.tcl
```

## Experimental one-bit model

From this directory in a Vitis command environment, run the 5,000-image
C simulation.

```text
vitis-run --mode hls --tcl experimental/run_csim.tcl
```

The script uses `csim_runner.cpp`, the corrected model, and its matching data.
Expected accuracy is **4,433/5,000 (88.66%)**, with zero invalid predictions.
Generated simulation files go under the ignored `experimental/build/` folder.
The original experimental `tb_mlp.cpp` retains its 500-image limit and older paths.
The experimental HLS synthesis/export script is still to be added.

See the [root README](../README.md) for the matching apps, XSAs, and board logs.
