`timescale 1ns/1ps
module MLP(
input wire ap_clk, ap_rst, ap_start,
output reg ap_done,
output wire ap_idle, ap_ready,
output reg [31:0] y,
output reg y_ap_vld,
output wire [5:0] X_0_address0,
output wire X_0_ce0,
input wire [15:0] X_0_q0,
output wire [5:0] X_1_address0,
output wire X_1_ce0,
input wire [15:0] X_1_q0,
output wire [5:0] X_2_address0,
output wire X_2_ce0,
input wire [15:0] X_2_q0,
output wire [5:0] X_3_address0,
output wire X_3_ce0,
input wire [15:0] X_3_q0,
output wire [5:0] X_4_address0,
output wire X_4_ce0,
input wire [15:0] X_4_q0,
output wire [5:0] X_5_address0,
output wire X_5_ce0,
input wire [15:0] X_5_q0,
output wire [5:0] X_6_address0,
output wire X_6_ce0,
input wire [15:0] X_6_q0,
output wire [5:0] X_7_address0,
output wire X_7_ce0,
input wire [15:0] X_7_q0,
output wire [5:0] X_8_address0,
output wire X_8_ce0,
input wire [15:0] X_8_q0,
output wire [5:0] X_9_address0,
output wire X_9_ce0,
input wire [15:0] X_9_q0,
output wire [5:0] X_10_address0,
output wire X_10_ce0,
input wire [15:0] X_10_q0,
output wire [5:0] X_11_address0,
output wire X_11_ce0,
input wire [15:0] X_11_q0,
output wire [5:0] X_12_address0,
output wire X_12_ce0,
input wire [15:0] X_12_q0,
output wire [5:0] X_13_address0,
output wire X_13_ce0,
input wire [15:0] X_13_q0);
integer remaining=0, starts=0, addr, previous;
reg [799:0] expected;
assign ap_idle=(remaining==0);
assign ap_ready=ap_done;
assign X_0_address0 = addr;
assign X_0_ce0 = remaining>0 && addr<56;
assign X_1_address0 = addr;
assign X_1_ce0 = remaining>0 && addr<56;
assign X_2_address0 = addr;
assign X_2_ce0 = remaining>0 && addr<56;
assign X_3_address0 = addr;
assign X_3_ce0 = remaining>0 && addr<56;
assign X_4_address0 = addr;
assign X_4_ce0 = remaining>0 && addr<56;
assign X_5_address0 = addr;
assign X_5_ce0 = remaining>0 && addr<56;
assign X_6_address0 = addr;
assign X_6_ce0 = remaining>0 && addr<56;
assign X_7_address0 = addr;
assign X_7_ce0 = remaining>0 && addr<56;
assign X_8_address0 = addr;
assign X_8_ce0 = remaining>0 && addr<56;
assign X_9_address0 = addr;
assign X_9_ce0 = remaining>0 && addr<56;
assign X_10_address0 = addr;
assign X_10_ce0 = remaining>0 && addr<56;
assign X_11_address0 = addr;
assign X_11_ce0 = remaining>0 && addr<56;
assign X_12_address0 = addr;
assign X_12_ce0 = remaining>0 && addr<56;
assign X_13_address0 = addr;
assign X_13_ce0 = remaining>0 && addr<56;
always @(posedge ap_clk) begin
 if(ap_rst) begin remaining<=0; starts<=0; ap_done<=0; y<=0; y_ap_vld<=0; addr<=0; previous<=-1; end
 else begin
  ap_done<=0; y_ap_vld<=0;
  if(ap_start && remaining==0) begin remaining<=60; starts<=starts+1; addr<=0; previous<=-1; end
  else if(remaining>0) begin
   remaining<=remaining-1;
   if(addr<56) begin previous<=addr; addr<=addr+1; end else previous<=-1;
   if(previous>=0 && X_0_q0 !== (expected[799-(14*previous+0)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 0 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_1_q0 !== (expected[799-(14*previous+1)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 1 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_2_q0 !== (expected[799-(14*previous+2)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 2 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_3_q0 !== (expected[799-(14*previous+3)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 3 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_4_q0 !== (expected[799-(14*previous+4)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 4 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_5_q0 !== (expected[799-(14*previous+5)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 5 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_6_q0 !== (expected[799-(14*previous+6)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 6 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_7_q0 !== (expected[799-(14*previous+7)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 7 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_8_q0 !== (expected[799-(14*previous+8)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 8 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_9_q0 !== (expected[799-(14*previous+9)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 9 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_10_q0 !== (expected[799-(14*previous+10)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 10 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_11_q0 !== (expected[799-(14*previous+11)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 11 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_12_q0 !== (expected[799-(14*previous+12)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 12 synchronous data mismatch at address %d", previous);
   if(previous>=0 && X_13_q0 !== (expected[799-(14*previous+13)] ? 16'h4000 : 16'h0000))
    $fatal(1,"Bank 13 synchronous data mismatch at address %d", previous);
   if(remaining==1) begin y<=7; y_ap_vld<=1; ap_done<=1; end
  end
 end
end
endmodule
