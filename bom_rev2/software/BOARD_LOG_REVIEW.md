# Teammate board-log review, 2026-12-02

Evidence: user-supplied UART screenshot and Bom's source file
bom_rev2_timer_fix_main.c. Full UART text, exact board/tool versions, and
ELF/source build correspondence have not yet been independently confirmed.

The screenshot shows 5000/5000 complete, 4619 correct, accuracy 92.38%.
This is binary-input accuracy (threshold >= 0.5), not grayscale C-sim accuracy.
Bom's source enables the Cortex-A9 global timer by writing 1 to 0xF8F00208.

The screenshot's printed mean times are incorrect. The BSP macro expands
to CPU_FREQ/2 without parentheses, changing division/remainder precedence
in print_time. This is a conversion bug, not evidence that raw ticks are
incorrect. V2 first evaluates the frequency into a uint64_t variable.

Using the screenshot frequency 333333343 Hz and N=5000:

| Interval | Total ticks | Recalculated mean us/image |
|---|---:|---:|
| 25 AXI writes | 16091973 | 9.655 |
| Start to observed valid, includes polling | 664292920 | 398.576 |
| Load through result read, excludes UART | 680972056 | 408.583 |

Start-to-valid min/max ticks: 132850 / 132891. Calculated values above are
derived from the screenshot, not a fresh v2 measurement. The timer frequency
printed by the BSP truncates CPU_FREQ/2 by half a hertz for this configuration;
this is negligible at the displayed precision.

The 5000-image result establishes a completed teammate test. It does not
establish pure core latency, CPU-only speedup, or Implement 2 performance.
V2 board retest and full UART text remain pending. No bitstream was changed.
