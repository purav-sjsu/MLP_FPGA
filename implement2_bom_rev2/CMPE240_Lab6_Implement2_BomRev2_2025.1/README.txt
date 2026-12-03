Implement 2 / Bom Rev.2 board handoff

Status: software ELF verified; board execution and binary accuracy PENDING.
Tools: Vivado/Vitis 2025.1. Assignment requires 2025.2; retain this difference.
Target: Zybo Z7-10, standalone ps7_cortexa9_0, PL 50 MHz.

Files:
  mlp2_app.elf: newly built Implement 2 application, -O0
  implement2_bom_rev2.bit: matching Implement 2 programmable logic
  implement2_bom_rev2.xsa: hardware export
  ps7_init.tcl: PS/DDR initialization from matching platform
  main.c, dataset_bom_rev2.h: exact application sources
  SHA256SUMS.txt: artifact hashes

Vitis GUI board run:
1. Connect JTAG and USB UART, power board, use JTAG boot configuration.
2. Open UART terminal, start with 115200 baud, 8 data bits, no parity,
   1 stop bit, no flow control. PS init uses UART1 at approximately 115200.
3. Select mlp2_app and open its hardware Run/Debug launch configuration.
4. Enable system reset and program device; select this package's BIT.
5. Use PS7 initialization: select this package's ps7_init.tcl and enable
   both ps7_init and ps7_post_config. The generated mlp2_bom_rev2.tcl is an
   IP driver generator, NOT a PS initialization script.
6. Download this package's mlp2_app.elf to ps7_cortexa9_0 and run/resume.
   Open UART logging BEFORE running. Programming BIT alone does not run ELF.
7. Save complete raw UART output and return it with board/tool versions.
   Expect base=0x43C00000, nonzero advancing timer frequency,
   10 progress lines (500 through 5000), COMPLETE accuracy and three timing
   summaries plus start-to-valid min/max ticks.
8. If FAIL or ABORT occurs, save all output including image index/status,
   reset/reinitialize before retrying. Do not report partial-run accuracy.

Dataset: 5000 binary images and labels embedded in ELF; no SD card or UART
image upload is needed. Pixel p = word p/32, bit 31-(p%32).
Registers: image 0x00..0x60; start 0x64; status 0x68; result 0x6C.
Status: busy bit0, latched valid bit1, idle bit2, ready bit3.

ELF verification (new Implement 2 build):
  ARM ELF32 little-endian executable, hard-float ABI, entry 0x00100000.
  LOAD memory ranges lie in DDR; main compiled with cortex-a9 and -O0.
  dataset_images: 0x0010843C, 500000 bytes.
  dataset_truth:  0x0018255C, 5000 bytes.
  XTime_GetTime linked; main uses xiltimer.h.
  size (timer fix v2): text 557043, data 1784, bss 22956 bytes.
  New BSP macro XPAR_MLP2_BOM_REV2_0_BASEADDR = 0x43C00000.
  UART stdin/stdout = ps7_uart_1 / 0xE0001000.
  BIT SHA256 equals the successful Implement 2 Vivado output.

Timing: all 5000 images count; UART excluded from measured intervals.
25 AXI writes includes CPU loop/timer overhead. Start-to-observed-valid
includes start AXI write, polling and timer overhead; not pure core cycles.
Load-through-result excludes initial idle wait/scoring/statistics/UART.
Convert raw ticks using printed timer frequency, not the 50 MHz PL clock.
No CPU-only baseline or speedup is computed by this application.

No board run, real-core binary accuracy, or measured board timing has been
established by the software build. Old software/README.md compilation
evidence belongs to Implement 1; this handoff describes the new ELF.
