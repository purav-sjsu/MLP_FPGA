# Bom-based MLP wrapper Rev.2 — group review snapshot

This directory preserves the Bom-derived 784-port implementation developed on
2026-12-02. It is an additional review snapshot; the existing root sources are
left as they were on upstream main (5e64d33). No merge or team adoption is implied.

## Start here

- AXI implementation: `ip_repo/mlp_wrapper_1_0/hdl/mlp_wrapper_slave_lite_v1_0_S00_AXI.v`
- Packaged IP: `ip_repo/mlp_wrapper_1_0/component.xml` (1.0, core revision 2).
- Actual core and dependencies: `ip_repo/mlp_wrapper_1_0/bom_core/`.
- Saved complete PS7 system: `hardware/design_1.bd`.
- Standalone ARM 5000-image application: `software/main.c`.
- Dataset, software verification status and board handoff: `software/README.md`.
- Register details/test scope: `verification/README.md`.

The core RTL/ROM/XCI files were obtained from Bom's supplied MLP_FPGA archive,
under `mlp1_component/hls/impl/ip/hdl/`. The AXI shell derives from Bom's
wrapper; Rev.2 contains subsequent reset, AXI handshake, start/status/result,
write-strobe, busy-protection and read-backpressure corrections. This is the
modified, integrated version, not an untouched copy of yesterday's wrapper.
HLS was not rerun for this snapshot. All 784 pixel connections were preserved.

## Compatibility contract

| Item | This directory | Root main-branch implementation |
|---|---|---|
| Core input | X_0 through X_783 (16-bit each) | X_address0 / X_ce0 / X_q0 |
| Pixel 0 | word 0 bit 31 | word 0 bit 0 |
| Pixel 783 | word 24 bit 16 | word 24 bit 15 |
| 0x64 | bit 0 start | bit 0 start |
| 0x68 | bit 0 busy, bit 1 valid, bit 2 idle, bit 3 ready | bit 0 done, bit 1 idle |
| 0x6C | latched prediction | latched prediction |

Both paths use 25 image words (0x00 through 0x60), but their software and image
packing differ. Do not use root `vivado/main.c`, root `dataset.h`, or the root
ap_memory wrapper unchanged with this hardware. Pixel bits become fixed-point
0x0000/0x4000 (0.0/1.0 in ap_fixed<16,2>).

## Verified status and remaining work

- Original local project: synthesis, implementation and bitstream generation
  completed in Vivado 2025.1, targeting Zybo Z7-10 / xc7z010clg400-1.
- PS7 M_AXI_GP0 -> SmartConnect -> mlp_wrapper_0, FCLK0 = 50 MHz;
  peripheral address 0x43C00000..0x43C0FFFF. Saved BD includes DDR/FIXED_IO
  and the Digilent PS7 preset.
- Original routed timing: WNS +9.860 ns, TNS 0, WHS +0.026 ns, THS 0.
  The original timing report is retained under `evidence/`.
- Isolated AXI/control simulation passed at 1990 ns. The test uses an MLP
  control stub, so it does not verify real neural inference or accuracy.
- Vitis platform and original single-image application compiled in 2025.1.
  The current `software/main.c` embeds 5000 labeled binary images, uses Bom
  MSB-first packing and Rev.2 status, and reports accuracy and timing. This
  extended application compiled/linked locally; see `software/README.md`.
  No board execution has been performed here.
- Full 5000-image binary accuracy, real-core numerical validation and on-board
  timing/accuracy remain unverified. This snapshot is not a completed Lab6
  baseline. The assignment specifies 2025.2; this work used 2025.1.
- Digilent preset DDR DQS skew warnings were retained, not changed to zero.
  The original packaging also had warnings; no claim of warning-free rebuild.

## Recreate / inspect

Use a Vivado 2025.1 command environment. Paths below are relative to this folder.
The copied Digilent Zybo board definition is provided under `board_files/`
(upstream: https://github.com/Digilent/vivado-boards/tree/master/new/board_files/zybo-z7-10/A.0).

```
vivado -mode batch -source verification/run.tcl
vivado -mode batch -source hardware/recreate.tcl
# Optional full hardware build (takes considerably longer):
vivado -mode batch -source hardware/recreate.tcl -tclargs build
```

`recreate.tcl` imports the saved BD in a new ignored `build/vivado` project,
registers this packaged IP, validates it, generates targets, and sets the BD HDL
wrapper as top. The optional build mode also exports a bitstream-containing XSA.
This portable recreation script was tested on this snapshot in Vivado 2025.1:
project creation, BD validation, target generation and HDL wrapper creation
completed successfully. The isolated control simulation was also rerun and
passed at 1990 ns. Original hardware-build success above refers to the original
GUI project; full synthesis/implementation were not rerun for this upload.
The script intentionally stops if its output XPR already exists.

For Vitis Unified IDE, create a new platform from the exported XSA, select
`standalone`, `ps7_cortexa9_0`, and create an empty C application using
`software/main.c` and place `software/dataset_bom_rev2.h` beside it. Confirm
the BSP defines `XPAR_MLP_WRAPPER_0_BASEADDR` as
0x43C00000 and UART stdout is configured for the board. Add main.c to the
application source list, build, then program/debug on the board.

Large generated artifacts are intentionally excluded from Git. Original local
artifacts available separately for team Drive sharing:

- `project_1/design_1_wrapper.xsa`
- `project_1/project_1.runs/impl_1/design_1_wrapper.bit`
- `vitis_baseline/mlp_app/build/mlp_app.elf`

The copied legacy IP driver is part of the package metadata; its autogenerated
self-test is not the Rev.2 inference test. Use the documented register map.
The isolated MLP_control_stub.v must never be added to production IP sources.
