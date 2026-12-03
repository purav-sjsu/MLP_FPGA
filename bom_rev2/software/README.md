# Bom Rev.2: 5000-image test handoff

## Data loading

Use main.c and dataset_bom_rev2.h from THIS directory together.
All 5000 images and labels are embedded in the header, preserving the row
order of mlp/input.csv and mlp/truth.csv. They are const data in the ELF,
loaded into DDR by the Vitis debugger. No SD card, UART image upload or
board filesystem is required. Dataset storage is 500,000 bytes of images
plus 5,000 bytes of labels. Use a DDR linker configuration.

The ARM reads each row, waits for busy=0 AND core idle=1, writes the 25 AXI
image words, starts the core, polls result_valid and reads the prediction.
Status busy is bit 0, valid bit 1, idle bit 2. An accepted start clears old
valid. Pixel p maps to word p/32 bit 31-(p%32). Pixel 783 is word 24 bit 16;
the low 16 padding bits are zero. The threshold is >= 0.5, preserving the
existing binary dataset convention. The core receives 0x0000/0x4000.
This test measures binary input accuracy, not original grayscale accuracy.

## Teammate steps: Vitis Unified IDE

1. Pull branch bom-wrapper-rev2-review.
2. Use the existing Bom Rev.2 XSA/platform and matching Zybo Z7-10 bitstream.
   Build the APPLICATION for this change; a hardware rebuild is unnecessary.
3. Replace the application's smoke-test main.c with this main.c; add
   dataset_bom_rev2.h beside it. Compile only one application main.c.
   pack_dataset.py is a PC utility, not an application source.
4. Build for standalone ps7_cortexa9_0. The tested 2025.1 BSP supplies
   xiltimer.h / XTime_GetTime. Confirm XPAR_MLP_WRAPPER_0_BASEADDR is
   0x43C00000, DDR is selected in the linker, and stdout uses the board UART.
   The existing local app uses -O0; record the optimization setting.
5. Open a UART terminal at the BSP's configured baud rate. Program the
   matching bitstream, initialize/reset PS and accelerator, download the
   NEW ELF and run. Programming the bitstream alone does not run this test.
6. Save the complete UART log: timer frequency, ten progress lines, final
   COMPLETE accuracy and timing. Return the log and tool/hardware versions.
   If ABORT appears, save the image index and status and reset before retry.
   Partial runs do not report full-dataset accuracy.

## Timing definitions

All 5000 images count; no warm-up is discarded. UART output is outside
measured intervals. The program reports raw tick sums and mean times for:

- 25 AXI writes, including CPU loop and timer overhead.
- Start write through observed valid, including AXI/polling/timer overhead.
  This is software-observed latency, not pure core cycle latency.
- Loading through result read, excluding initial idle wait, scoring,
  statistics and UART. This is not whole-program wall time.

Min/max start-to-valid ticks are also printed. Convert with the printed
timer frequency, not the 50 MHz PL clock. Timer deadlines plus finite poll
counts stop hangs; predictions outside 0..9 abort. No CPU-only MLP or
speedup comparison is implemented.

## Regenerate / verify offline

From repository root, Python 3.10+ standard library only:

```
python bom_rev2/software/pack_dataset.py
python bom_rev2/software/pack_dataset.py --check
```

Optional --data-dir and --output override the defaults. The utility validates
source dimensions/ranges/counts and labels, packs the header, independently
unpacks every emitted pixel and checks labels/order and padding. --check also
requires exact reproducibility. Source CSV SHA256 hashes are in the header.
The root legacy vivado/dataset.h and scripts/dataset.py keep their old format.

## Verification status: 2026-12-02

Generation and --check PASS: all 3,920,000 binary pixels, 5000 labels, padding.
The Vitis 2025.1 application compiled/linked with the existing mlp_platform
BSP at -O0. ELF size: text 556875, data 1784, bss 22956 bytes.
The local active application main/header match these repository sources.
HLS and completed hardware were not rebuilt.

No board was available. UART operation, real-core predictions, 5000-image
accuracy and measured board timing are PENDING. Offline packing/compilation
does not establish accuracy. Previous wrapper simulation used a control stub.
