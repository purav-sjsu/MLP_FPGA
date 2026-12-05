`timescale 1 ns / 1 ps

	module myip_slave_lite_v1_0_S00_AXI #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line

		// Width of S_AXI data bus
		parameter integer C_S_AXI_DATA_WIDTH	= 32,
		// Width of S_AXI address bus
		parameter integer C_S_AXI_ADDR_WIDTH	= 7
	)
	(
		// Users to add ports here

		// User ports ends
		// Do not modify the ports beyond this line

		// Global Clock Signal
		input wire  S_AXI_ACLK,
		// Global Reset Signal. This Signal is Active LOW
		input wire  S_AXI_ARESETN,
		// Write address (issued by master, acceped by Slave)
		input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
		// Write channel Protection type. This signal indicates the
    		// privilege and security level of the transaction, and whether
    		// the transaction is a data access or an instruction access.
		input wire [2 : 0] S_AXI_AWPROT,
		// Write address valid. This signal indicates that the master signaling
    		// valid write address and control information.
		input wire  S_AXI_AWVALID,
		// Write address ready. This signal indicates that the slave is ready
    		// to accept an address and associated control signals.
		output wire  S_AXI_AWREADY,
		// Write data (issued by master, acceped by Slave) 
		input wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
		// Write strobes. This signal indicates which byte lanes hold
    		// valid data. There is one write strobe bit for each eight
    		// bits of the write data bus.    
		input wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
		// Write valid. This signal indicates that valid write
    		// data and strobes are available.
		input wire  S_AXI_WVALID,
		// Write ready. This signal indicates that the slave
    		// can accept the write data.
		output wire  S_AXI_WREADY,
		// Write response. This signal indicates the status
    		// of the write transaction.
		output wire [1 : 0] S_AXI_BRESP,
		// Write response valid. This signal indicates that the channel
    		// is signaling a valid write response.
		output wire  S_AXI_BVALID,
		// Response ready. This signal indicates that the master
    		// can accept a write response.
		input wire  S_AXI_BREADY,
		// Read address (issued by master, acceped by Slave)
		input wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
		// Protection type. This signal indicates the privilege
    		// and security level of the transaction, and whether the
    		// transaction is a data access or an instruction access.
		input wire [2 : 0] S_AXI_ARPROT,
		// Read address valid. This signal indicates that the channel
    		// is signaling valid read address and control information.
		input wire  S_AXI_ARVALID,
		// Read address ready. This signal indicates that the slave is
    		// ready to accept an address and associated control signals.
		output wire  S_AXI_ARREADY,
		// Read data (issued by slave)
		output wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
		// Read response. This signal indicates the status of the
    		// read transfer.
		output wire [1 : 0] S_AXI_RRESP,
		// Read valid. This signal indicates that the channel is
    		// signaling the required read data.
		output wire  S_AXI_RVALID,
		// Read ready. This signal indicates that the master can
    		// accept the read data and response information.
		input wire  S_AXI_RREADY
	);

	// AXI4-Lite signals and the 25 input registers.
	reg [C_S_AXI_ADDR_WIDTH-1:0] axi_awaddr;
	reg [C_S_AXI_DATA_WIDTH-1:0] axi_wdata;
	reg [(C_S_AXI_DATA_WIDTH/8)-1:0] axi_wstrb;
	reg axi_aw_stored, axi_w_stored;
	reg axi_bvalid;
	reg [1:0] axi_bresp;
	reg [C_S_AXI_ADDR_WIDTH-1:0] axi_araddr;
	reg axi_rvalid;
	reg [1:0] axi_rresp;

	reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg [0:24];
	reg ap_start_reg;
	integer i;

	wire write_complete = axi_aw_stored && axi_w_stored && !axi_bvalid;

	assign S_AXI_AWREADY = !axi_aw_stored && !axi_bvalid;
	assign S_AXI_WREADY  = !axi_w_stored  && !axi_bvalid;
	assign S_AXI_BVALID = axi_bvalid;
	assign S_AXI_BRESP  = axi_bresp;
	assign S_AXI_ARREADY = !axi_rvalid;
	assign S_AXI_RVALID = axi_rvalid;
	assign S_AXI_RRESP  = axi_rresp;

	// HLS ap_ctrl_hs signals.
	wire ap_done;
	wire ap_idle;
	wire ap_ready;
	wire [31:0] y;
	wire y_ap_vld;

	// HLS default ap_memory interface for X[784].
	wire [9:0] X_address0;
	wire X_ce0;
	wire X_q0;

	// The 25th register contains only X[768] through X[783].
	assign X_q0 = (X_address0 < 10'd784) ?
	              slv_reg[X_address0[9:5]][X_address0[4:0]] : 1'b0;

	// AXI read-data multiplexer.
	assign S_AXI_RDATA = (axi_araddr < 7'h64) ?
	                     slv_reg[axi_araddr[6:2]] :
	                     (axi_araddr == 7'h64) ? {31'b0, ap_start_reg} :
	                     (axi_araddr == 7'h68) ? {28'b0, ap_ready,
	                                                ap_idle, ap_done,
	                                                y_ap_vld} :
	                     (axi_araddr == 7'h6c) ? y :
	                     {C_S_AXI_DATA_WIDTH{1'b0}};

	always @(posedge S_AXI_ACLK) begin
		if (!S_AXI_ARESETN) begin
			axi_awaddr   <= {C_S_AXI_ADDR_WIDTH{1'b0}};
			axi_wdata    <= {C_S_AXI_DATA_WIDTH{1'b0}};
			axi_wstrb    <= {(C_S_AXI_DATA_WIDTH/8){1'b0}};
			axi_aw_stored <= 1'b0;
			axi_w_stored  <= 1'b0;
			axi_bvalid   <= 1'b0;
			axi_bresp    <= 2'b00;
			axi_araddr   <= {C_S_AXI_ADDR_WIDTH{1'b0}};
			axi_rvalid   <= 1'b0;
			axi_rresp    <= 2'b00;
			ap_start_reg <= 1'b0;
			for (i = 0; i < 25; i = i + 1)
				slv_reg[i] <= {C_S_AXI_DATA_WIDTH{1'b0}};
		end else begin
			// Capture AXI write address and data independently.
			if (S_AXI_AWVALID && S_AXI_AWREADY) begin
				axi_awaddr    <= S_AXI_AWADDR;
				axi_aw_stored <= 1'b1;
			end
			if (S_AXI_WVALID && S_AXI_WREADY) begin
				axi_wdata    <= S_AXI_WDATA;
				axi_wstrb    <= S_AXI_WSTRB;
				axi_w_stored <= 1'b1;
			end

			// Keep ap_start asserted until the HLS block accepts it.
			if (ap_start_reg && ap_ready)
				ap_start_reg <= 1'b0;

			if (write_complete) begin
				if (axi_awaddr < 7'h64) begin
					for (i = 0; i < C_S_AXI_DATA_WIDTH/8; i = i + 1)
						if (axi_wstrb[i])
							slv_reg[axi_awaddr[6:2]][8*i +: 8]
								<= axi_wdata[8*i +: 8];
				end else if ((axi_awaddr == 7'h64) && axi_wstrb[0]) begin
					if (axi_wdata[0])
						ap_start_reg <= 1'b1;
				end

				axi_aw_stored <= 1'b0;
				axi_w_stored  <= 1'b0;
				axi_bvalid    <= 1'b1;
				axi_bresp     <= 2'b00; // OKAY
			end

			if (axi_bvalid && S_AXI_BREADY)
				axi_bvalid <= 1'b0;

			// Accept one read until its response is consumed.
			if (S_AXI_ARVALID && S_AXI_ARREADY) begin
				axi_araddr <= S_AXI_ARADDR;
				axi_rvalid <= 1'b1;
				axi_rresp  <= 2'b00; // OKAY
			end

			if (axi_rvalid && S_AXI_RREADY)
				axi_rvalid <= 1'b0;
		end
	end

	MLP mlp (
		.ap_clk      (S_AXI_ACLK),
		.ap_rst      (~S_AXI_ARESETN),
		.ap_start    (ap_start_reg),
		.ap_done     (ap_done),
		.ap_idle     (ap_idle),
		.ap_ready    (ap_ready),
		.X_address0 (X_address0),
		.X_ce0      (X_ce0),
		.X_q0       (X_q0),
		.y          (y),
		.y_ap_vld   (y_ap_vld)
	);

	endmodule




