`timescale 1ns/1ps
module wrapper_control_tb;
reg clk=0; always #5 clk=~clk;
reg rstn=0;
reg [6:0] awaddr=0, araddr=0;
reg awvalid=0,wvalid=0,bready=0,arvalid=0,rready=0;
reg [31:0] wdata=0;
reg [3:0] wstrb=0;
wire awready,wready,bvalid,arready,rvalid;
wire [1:0] bresp,rresp;
wire [31:0] rdata;
mlp2_bom_rev2_slave_lite_v1_0_S00_AXI dut(
 .S_AXI_ACLK(clk),.S_AXI_ARESETN(rstn),
 .S_AXI_AWADDR(awaddr),.S_AXI_AWPROT(3'b0),.S_AXI_AWVALID(awvalid),.S_AXI_AWREADY(awready),
 .S_AXI_WDATA(wdata),.S_AXI_WSTRB(wstrb),.S_AXI_WVALID(wvalid),.S_AXI_WREADY(wready),
 .S_AXI_BRESP(bresp),.S_AXI_BVALID(bvalid),.S_AXI_BREADY(bready),
 .S_AXI_ARADDR(araddr),.S_AXI_ARPROT(3'b0),.S_AXI_ARVALID(arvalid),.S_AXI_ARREADY(arready),
 .S_AXI_RDATA(rdata),.S_AXI_RRESP(rresp),.S_AXI_RVALID(rvalid),.S_AXI_RREADY(rready));

task automatic write_reg(input [6:0] addr,input [31:0] data,input [3:0] strb,
                         input integer aw_delay,input integer w_delay,input integer b_delay);
 begin
 fork
  begin
   repeat(aw_delay) @(negedge clk);
   @(negedge clk); awaddr=addr; awvalid=1;
   do @(posedge clk); while(!awready);
   @(negedge clk); awvalid=0; awaddr=7'h7c;
  end
  begin
   repeat(w_delay) @(negedge clk);
   @(negedge clk); wdata=data; wstrb=strb; wvalid=1;
   do @(posedge clk); while(!wready);
   @(negedge clk); wvalid=0; wdata=0; wstrb=0;
  end
 join
 wait(bvalid);
 repeat(b_delay) begin
  @(posedge clk); if(!bvalid || bresp!==0) $fatal(1,"Write response lost under backpressure");
 end
 @(negedge clk); bready=1;
 @(posedge clk); if(!bvalid || bresp!==0) $fatal(1,"Bad write response");
 @(negedge clk); bready=0;
 end
endtask

task automatic read_reg(input [6:0] addr, input integer stall, output [31:0] value);
 reg [31:0] held;
 begin
 @(negedge clk); araddr=addr; arvalid=1;
 do @(posedge clk); while(!arready);
 @(negedge clk); arvalid=0; araddr=7'h7c;
 wait(rvalid); held=rdata;
 repeat(stall) begin
  @(posedge clk); if(!rvalid || rdata!==held || rresp!==0) $fatal(1,"Read changed under backpressure");
 end
 @(negedge clk); rready=1; value=rdata;
 @(posedge clk); if(!rvalid) $fatal(1,"Read response lost");
 @(negedge clk); rready=0;
 end
endtask

task automatic reset_dut;
 begin
 @(negedge clk); rstn=0;
 repeat(4) @(negedge clk);
 rstn=1; repeat(4) @(negedge clk);
 end
endtask

reg [31:0] value;
integer i;
initial begin
 dut.mlp.expected={32'h8123ab67,32'h80000000,704'b0,32'h00010000};
 reset_dut();
 read_reg(7'h68,3,value);
 if(value!==4) $fatal(1,"Reset status incorrect: %h",value);
 // Address first, data first, byte strobes, and held B response.
 write_reg(0,32'h81234567,15,0,4,5);
 write_reg(0,32'h0000ab00,2,5,0,3);
 read_reg(0,5,value);
 if(value!==32'h8123ab67) $fatal(1,"Byte strobe or write ordering failure: %h",value);
 write_reg(4,32'h80000000,15,0,0,0);
 write_reg(7'h60,32'h00010000,15,0,0,0);
 if(dut.mlp.starts!==0) $fatal(1,"Image write incorrectly started core");
 // Zero strobe must not start.
 write_reg(7'h64,1,0,0,0,0);
 if(dut.mlp.starts!==0) $fatal(1,"Start ignored byte strobe");
 write_reg(7'h64,1,1,0,0,0);
 if(dut.mlp.starts!==1) $fatal(1,"Expected one start");

 // Stall status read across completion; RDATA must remain its initial snapshot.
 fork
  begin
   read_reg(7'h68,80,value);
   if(value[1:0]!==2'b01) $fatal(1,"Initial busy snapshot incorrect: %h",value);
  end
  begin
   write_reg(0,0,15,0,0,0);
   write_reg(7'h64,1,1,0,0,4);
  end
 join
 if(dut.mlp.starts!==1) $fatal(1,"Busy start was not ignored");
 read_reg(0,0,value);
 if(value!==32'h8123ab67) $fatal(1,"Busy image protection failed");
 read_reg(7'h68,0,value);
 if(value[1:0]!==2'b10) $fatal(1,"Completion status incorrect: %h",value);
 read_reg(7'h6c,4,value);
 if(value!==7) $fatal(1,"Result not latched");
 read_reg(7'h68,0,value);
 if(!value[1]) $fatal(1,"Result validity was not sticky");
 write_reg(7'h64,1,1,0,0,0);
 read_reg(7'h68,0,value);
 if(value[1:0]!==2'b01) $fatal(1,"Restart did not clear result valid");
 // Reset while busy must cancel and clear both wrapper and core.
 reset_dut();
 read_reg(7'h68,0,value);
 if(value!==4) $fatal(1,"Reset while busy failed");
 read_reg(7'h6c,0,value); if(value!==0) $fatal(1,"Result reset failed");
 read_reg(0,0,value); if(value!==0) $fatal(1,"Image reset failed");

 // Exercise all bank addresses using multiple patterns and nonzero padding.
 for(integer trial=0; trial<4; trial=trial+1) begin
  for(integer wordno=0; wordno<25; wordno=wordno+1) begin
   value = $random;
   if(trial==0) value=0;
   if(trial==1) value=32'hffffffff;
   dut.mlp.expected[799-wordno*32 -: 32]=value;
   write_reg(wordno*4,value,15,0,0,0);
  end
  write_reg(7'h64,1,1,0,0,0);
  repeat(70) @(negedge clk);
  read_reg(7'h68,0,value);
  if(value[1:0]!==2'b10) $fatal(1,"Scan did not complete");
 end

 $display("PASS: AXI ordering, WSTRB, B/R backpressure, reset, start, pixel mapping, busy protection, result, restart");
 $finish;
end
initial begin #100000; $fatal(1,"Timeout"); end
endmodule
