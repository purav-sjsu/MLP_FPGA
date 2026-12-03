# Implement 2 - Bom Rev.2 external protocol

## Current delivery status

This directory is the independent Implement 2 delivery on branch
`implement2-bom-rev2`. The inherited Implement 1 files remain unchanged.

Vivado 2025.1 synthesis, implementation and bitstream generation completed.
Routed timing: WNS +9.590 ns, TNS 0, WHS +0.022 ns, THS 0;
setup/hold failing endpoints are zero. Negative DDR DQS skew from the board
preset was retained. Tools are 2025.1; the assignment requests 2025.2.

The new `mlp2_platform` and `mlp2_app` were built in an independent Vitis
workspace for standalone `ps7_cortexa9_0`. Application optimization is -O0,
linking uses DDR, stdout is UART1, and timing uses xiltimer/XTime_GetTime.
The new BSP defines `XPAR_MLP2_BOM_REV2_0_BASEADDR` as `0x43C00000`.
The new ARM ELF32 has entry 0x00100000 and embeds 505000 dataset bytes.

Download `CMPE240_Lab6_Implement2_BomRev2_2025.1_timer_fix_v2.zip` or use the
`CMPE240_Lab6_Implement2_BomRev2_2025.1` directory. Read its `HANDOFF.txt` for run instructions,
PS initialization selection, UART capture, and result return requirements.
The package contains matching BIT, XSA, ELF, PS init script, sources and hashes.

The current ELF includes timer fix v2: explicit A9 global timer enable and
corrected frequency-macro evaluation for mean-time conversion. It prints
`Implement 2 timer fix v2` and `Timer check PASS` before processing images.
The new ELF was rebuilt at -O0; board retest remains pending. Replace the
original ELF/ZIP before testing. BIT and XSA are unchanged.

Board execution, real-core binary accuracy, and board timing remain PENDING.
Preserve raw UART logs under `results/implement2/` when they become available.
No UART results are included or implied by this delivery.

The remaining sections are the original preparation record. Their statements
that synthesis/bitstream/XSA/new software builds are pending are historical
and superseded by the current delivery status above. The old software README
also contains Implement 1 paths and results; use the package HANDOFF instead.

## Original preparation record

Independent preparation dated 2026-12-02, using Vivado/Vitis 2025.1.
The assignment calls for 2025.2; record the actual tool version in the report.

## Reused sources

- Existing solution2 factor-14 HLS export from
  `part2_build/solution2/mlp/mlp2_component/hls/impl/ip/hdl`.
  All 176 copied RTL/ROM/IP dependency files are byte-identical to that export.
- Bom Rev.2 AXI register/control logic, unchanged except the module name.
- Existing PS7/DDR, 50 MHz clock, SmartConnect, reset and 0x43C00000 mapping
  from the saved Bom BD; its accelerator VLNV and instance now use
  `xilinx.com:user:mlp2_bom_rev2:1.0` / `mlp2_bom_rev2_0`.
- Bom Rev.2 5000-image binary dataset and software. Only the software base
  address macro changed to `XPAR_MLP2_BOM_REV2_0_BASEADDR`; verify this macro
  in the new BSP. Dataset and measurement definitions remain in software/README.md.

No Implement 1 project, IP, BSP, application or build was modified.
The existing legacy solution2 directories were not overwritten.

## Adapter

25 image words at 0x00..0x60, MSB-first; pixel 783 is word24 bit16.
0x64 bit0 starts only while !busy and idle. Status 0x68 is busy bit0,
latched result_valid bit1, core idle bit2, ready bit3. Result is at 0x6C.
Writes to image registers while busy are ignored.

Each core memory bank b reads pixel 14*address+b, address 0..55,
with one synchronous read cycle and CE hold behavior. Pixel values become
0x0000/0x4000. Reset clears bank read registers; out-of-range reads yield zero.
Padding is excluded from the 784-pixel vector.

## Validation completed

- Xvlog + xelab + xsim 2025.1: PASS at 10150 ns.
- Inherited AXI control regression: AW/W ordering, byte strobes, response
  backpressure, busy image/start protection, status snapshot, sticky result,
  restart and reset while busy.
- Bank-facing stub independently scanned all 784 pixels per completed scan,
  including all-zero/all-one and two random images with arbitrary padding.
- Static audit: every packaged source path exists; all HLS dependency bytes
  match the export; AXI/control prefix matches Bom Rev.2.
- Implement 1 Git working tree remained clean after preparation.

The stub verifies memory adaptation/control, not neural inference accuracy.
See evidence/control_xsim_PASS.log and evidence/static_audit.txt.
Test stubs belong only to verification/ and are absent from production file sets.

## Existing build findings

The legacy full solution2 system failed synthesis because
`MLP_fpext_32ns_64_2_no_dsp_1_ip` was missing. Its log is saved in evidence/.
This package includes all four floating-point XCI dependencies, but their
successful generation and full-system synthesis still require validation.

The existing HLS core-only implementation report records LUT1292, FF1949,
DSP46, BRAM28 (report's own resource count), post-route period7.330ns.
These are not this new full-system utilization/timing results. The old
5000-image grayscale Csim 92.8% is not binary or on-board accuracy.

## First GUI step

In Vivado 2025.1, close the current project without changing Implement 1.
In the Tcl Console run:

```tcl
source C:/Users/User/Desktop/lab6/implement2_bom_rev2/hardware/recreate.tcl
```

This script creates only build/vivado/implement2_bom_rev2.xpr, imports the new
IP and BD, validates the BD, generates output products, and creates the top
wrapper. It refuses to overwrite an existing XPR and leaves the new project open.
Do not add `build` yet. Review IP Status / Messages and the generated design.
If the script stops, preserve the first error before doing further steps.

Full synthesis, routed timing, bitstream, XSA, new BSP/ELF compilation,
real-core binary predictions and board accuracy/timing are PENDING.
The automated Vivado entry point stopped during startup with
`Failed to install all user apps`; direct simulator executables ran successfully.
No full hardware build was launched for this adaptation.

To repeat the stub regression from a configured Vivado command environment:

```tcl
source C:/Users/User/Desktop/lab6/implement2_bom_rev2/verification/run.tcl
```

The reconstruction script's optional `build` argument launches synthesis and
implementation; use only after the GUI inspection stage. All output stays in
this directory. The software README was copied from Implement 1 and its old
compilation/ELF evidence applies to that application, not a newly compiled
Implement 2 platform.
