# AXI wrapper control verification

Production source: ../ip_repo/mlp_wrapper_1_0/hdl/mlp_wrapper_slave_lite_v1_0_S00_AXI.v

This test uses MLP_control_stub.v, an isolated control model with all 784 parallel input ports. It checks AXI/control behavior, not neural-network predictions. Do not add the stub or this testbench to the packaged IP. The production Bom MLP is unchanged.

## Custom register map (32-bit accesses)

| Offset | Access | Meaning |
|---|---|---|
| 0x00..0x60 | RW | 25 packed image words. Pixel 0 = word 0 bit 31; pixel 783 = word 24 bit 16. Busy writes ignored, response OKAY. WSTRB honored. |
| 0x64 | W | bit 0: start; requires byte strobe 0, idle core and busy=0. Busy starts ignored. Reads return 0. |
| 0x68 | R | bit 0 busy; bit 1 latched result valid; bit 2 core idle; bit 3 core ready. Read does not clear. |
| 0x6C | R | Latched 32-bit class result; read only when result-valid=1. |

Start clears result-valid; reset clears data, state, and result. Read data snapshots at the AR handshake and remains stable while RVALID=1 and RREADY=0. Software waits for busy=0, writes all image words, starts, polls result-valid, reads result. No start queue.

## Validation scope

The test covers AW-before-W, W-before-AW, simultaneous presentation, byte strobes, response backpressure, reset while busy, no launch on image writes, busy protection, result latching, status read stalled across completion, and restart. Real-core end-to-end simulation and IP packaging validation remain separate checks.

Latest control simulation: PASS (Vivado Simulator 2025.1, 1990 ns). All 784 pixel connections match the pre-edit backup.
