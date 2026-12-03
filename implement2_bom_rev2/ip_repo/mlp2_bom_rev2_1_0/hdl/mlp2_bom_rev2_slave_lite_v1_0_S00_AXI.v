
`timescale 1 ns / 1 ps

	module mlp2_bom_rev2_slave_lite_v1_0_S00_AXI #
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

	// AXI4LITE signals
	reg [C_S_AXI_ADDR_WIDTH-1 : 0] 	axi_awaddr;
	reg  	axi_awready;
	reg  	axi_wready;
	reg [1 : 0] 	axi_bresp;
	reg  	axi_bvalid;
	reg [C_S_AXI_ADDR_WIDTH-1 : 0] 	axi_araddr;
	reg  	axi_arready;
	reg [1 : 0] 	axi_rresp;
	reg  	axi_rvalid;

	// Example-specific design signals
	// local parameter for addressing 32 bit / 64 bit C_S_AXI_DATA_WIDTH
	// ADDR_LSB is used for addressing 32/64 bit registers/memories
	// ADDR_LSB = 2 for 32 bits (n downto 2)
	// ADDR_LSB = 3 for 64 bits (n downto 3)
	localparam integer ADDR_LSB = (C_S_AXI_DATA_WIDTH/32) + 1;
	localparam integer OPT_MEM_ADDR_BITS = 4;
	//----------------------------------------------
	//-- Signals for user logic register space example
	//------------------------------------------------
	//-- Number of Slave Registers 25
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg0;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg1;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg2;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg3;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg4;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg5;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg6;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg7;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg8;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg9;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg10;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg11;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg12;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg13;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg14;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg15;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg16;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg17;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg18;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg19;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg20;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg21;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg22;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg23;
	reg [C_S_AXI_DATA_WIDTH-1:0]	slv_reg24;
	integer	 byte_index;

	reg         mlp_start;
    wire        mlp_done;
    wire        mlp_idle;
    wire        mlp_ready;
    wire [31:0] mlp_y;
    wire        mlp_y_valid;
    reg        mlp_busy;
    reg        mlp_result_valid;
    reg [31:0] mlp_result;
    

    // Snapshot reads at AR handshake; keep RDATA stable under backpressure.
    reg [C_S_AXI_DATA_WIDTH-1:0] axi_rdata;
    assign S_AXI_RDATA = axi_rdata;

    function [31:0] read_register;
        input [4:0] index;
        begin
            case (index)
                5'h00: read_register = slv_reg0;
                5'h01: read_register = slv_reg1;
                5'h02: read_register = slv_reg2;
                5'h03: read_register = slv_reg3;
                5'h04: read_register = slv_reg4;
                5'h05: read_register = slv_reg5;
                5'h06: read_register = slv_reg6;
                5'h07: read_register = slv_reg7;
                5'h08: read_register = slv_reg8;
                5'h09: read_register = slv_reg9;
                5'h0A: read_register = slv_reg10;
                5'h0B: read_register = slv_reg11;
                5'h0C: read_register = slv_reg12;
                5'h0D: read_register = slv_reg13;
                5'h0E: read_register = slv_reg14;
                5'h0F: read_register = slv_reg15;
                5'h10: read_register = slv_reg16;
                5'h11: read_register = slv_reg17;
                5'h12: read_register = slv_reg18;
                5'h13: read_register = slv_reg19;
                5'h14: read_register = slv_reg20;
                5'h15: read_register = slv_reg21;
                5'h16: read_register = slv_reg22;
                5'h17: read_register = slv_reg23;
                5'h18: read_register = slv_reg24;
                5'h19: read_register = 32'b0;
                5'h1A: read_register = {28'b0, mlp_ready, mlp_idle,
                                        mlp_result_valid, mlp_busy};
                5'h1B: read_register = mlp_result;
                default: read_register = 32'b0;
            endcase
        end
    endfunction
	// I/O Connections assignments

	assign S_AXI_AWREADY	= axi_awready;
	assign S_AXI_WREADY	= axi_wready;
	assign S_AXI_BRESP	= axi_bresp;
	assign S_AXI_BVALID	= axi_bvalid;
	assign S_AXI_ARREADY	= axi_arready;
	assign S_AXI_RRESP	= axi_rresp;
	assign S_AXI_RVALID	= axi_rvalid;
	 //state machine varibles 
	 reg [1:0] state_write;
	 reg [1:0] state_read;
	 //State machine local parameters
	 localparam Idle = 2'b00,Raddr = 2'b10,Rdata = 2'b11 ,Waddr = 2'b10,Wdata = 2'b11;
	// Implement Write state machine
	// Outstanding write transactions are not supported by the slave i.e., master should assert bready to receive response on or before it starts sending the new transaction
        always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_awready <= 1'b0;
            axi_wready  <= 1'b0;
            axi_bvalid  <= 1'b0;
            axi_bresp   <= 2'b00;
            axi_awaddr  <= 0;
            state_write <= Idle;
        end else begin
            case (state_write)
                Idle: begin
                    axi_awready <= 1'b1;
                    axi_wready  <= 1'b0;
                    axi_bvalid  <= 1'b0;
                    state_write <= Waddr;
                end
    
                Waddr: begin
                    if (S_AXI_AWVALID && axi_awready) begin
                        axi_awaddr  <= S_AXI_AWADDR;
                        axi_awready <= 1'b0;
                        axi_wready  <= 1'b1;
                        state_write <= Wdata;
                    end
                end
    
                Wdata: begin
                    if (S_AXI_WVALID && axi_wready) begin
                        axi_wready  <= 1'b0;
                        axi_bvalid  <= 1'b1;
                        axi_bresp   <= 2'b00;
                        state_write <= 2'b01;
                    end
                end
    
                2'b01: begin
                    if (axi_bvalid && S_AXI_BREADY) begin
                        axi_bvalid  <= 1'b0;
                        axi_awready <= 1'b1;
                        state_write <= Waddr;
                    end
                end
    
                default: begin
                    axi_awready <= 1'b0;
                    axi_wready  <= 1'b0;
                    axi_bvalid  <= 1'b0;
                    state_write <= Idle;
                end
            endcase
        end
    end                           

	// Implement memory mapped register select and write logic generation
	// The write data is accepted and written to memory mapped registers when
	// axi_awready, S_AXI_WVALID, axi_wready and S_AXI_WVALID are asserted. Write strobes are used to
	// select byte enables of slave registers while writing.
	// These registers are cleared when reset (active low) is applied.
	// Slave register write enable is asserted when valid address and data are available
	// and the slave is ready to accept the write address and write data.
	 

	always @( posedge S_AXI_ACLK )
	begin
	  if ( S_AXI_ARESETN == 1'b0 )
	    begin
	      slv_reg0 <= 0;
	      slv_reg1 <= 0;
	      slv_reg2 <= 0;
	      slv_reg3 <= 0;
	      slv_reg4 <= 0;
	      slv_reg5 <= 0;
	      slv_reg6 <= 0;
	      slv_reg7 <= 0;
	      slv_reg8 <= 0;
	      slv_reg9 <= 0;
	      slv_reg10 <= 0;
	      slv_reg11 <= 0;
	      slv_reg12 <= 0;
	      slv_reg13 <= 0;
	      slv_reg14 <= 0;
	      slv_reg15 <= 0;
	      slv_reg16 <= 0;
	      slv_reg17 <= 0;
	      slv_reg18 <= 0;
	      slv_reg19 <= 0;
	      slv_reg20 <= 0;
	      slv_reg21 <= 0;
	      slv_reg22 <= 0;
	      slv_reg23 <= 0;
	      slv_reg24 <= 0;
	    end 
	  else begin
	    if (S_AXI_WVALID && S_AXI_WREADY && !mlp_busy)
	      begin
	        case (axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB])
	          5'h00:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 0
	                slv_reg0[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h01:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 1
	                slv_reg1[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h02:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 2
	                slv_reg2[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h03:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 3
	                slv_reg3[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h04:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 4
	                slv_reg4[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h05:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 5
	                slv_reg5[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h06:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 6
	                slv_reg6[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h07:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 7
	                slv_reg7[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h08:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 8
	                slv_reg8[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h09:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 9
	                slv_reg9[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h0A:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 10
	                slv_reg10[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h0B:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 11
	                slv_reg11[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h0C:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 12
	                slv_reg12[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h0D:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 13
	                slv_reg13[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h0E:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 14
	                slv_reg14[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h0F:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 15
	                slv_reg15[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h10:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 16
	                slv_reg16[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h11:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 17
	                slv_reg17[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h12:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 18
	                slv_reg18[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h13:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 19
	                slv_reg19[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h14:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 20
	                slv_reg20[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h15:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 21
	                slv_reg21[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h16:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 22
	                slv_reg22[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h17:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 23
	                slv_reg23[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          5'h18:
	            for ( byte_index = 0; byte_index <= (C_S_AXI_DATA_WIDTH/8)-1; byte_index = byte_index+1 )
	              if ( S_AXI_WSTRB[byte_index] == 1 ) begin
	                // Respective byte enables are asserted as per write strobes 
	                // Slave register 24
	                slv_reg24[(byte_index*8) +: 8] <= S_AXI_WDATA[(byte_index*8) +: 8];
	              end  
	          default : begin
	                      slv_reg0 <= slv_reg0;
	                      slv_reg1 <= slv_reg1;
	                      slv_reg2 <= slv_reg2;
	                      slv_reg3 <= slv_reg3;
	                      slv_reg4 <= slv_reg4;
	                      slv_reg5 <= slv_reg5;
	                      slv_reg6 <= slv_reg6;
	                      slv_reg7 <= slv_reg7;
	                      slv_reg8 <= slv_reg8;
	                      slv_reg9 <= slv_reg9;
	                      slv_reg10 <= slv_reg10;
	                      slv_reg11 <= slv_reg11;
	                      slv_reg12 <= slv_reg12;
	                      slv_reg13 <= slv_reg13;
	                      slv_reg14 <= slv_reg14;
	                      slv_reg15 <= slv_reg15;
	                      slv_reg16 <= slv_reg16;
	                      slv_reg17 <= slv_reg17;
	                      slv_reg18 <= slv_reg18;
	                      slv_reg19 <= slv_reg19;
	                      slv_reg20 <= slv_reg20;
	                      slv_reg21 <= slv_reg21;
	                      slv_reg22 <= slv_reg22;
	                      slv_reg23 <= slv_reg23;
	                      slv_reg24 <= slv_reg24;
	                    end
	        endcase
	      end
	  end
	end    

	// Implement read state machine
	  always @(posedge S_AXI_ACLK)                                       
	    begin                                       
	      if (S_AXI_ARESETN == 1'b0)                                       
	        begin                                       
	         //asserting initial values to all 0's during reset                                       
	         axi_arready <= 1'b0;                                       
	         axi_rvalid <= 1'b0;                                       
	         axi_rresp <= 1'b0;                                       
	         state_read <= Idle;
             axi_araddr <= 0;
             axi_rdata <= 0;                                       
	        end                                       
	      else                                       
	        begin                                       
	          case(state_read)                                       
	            Idle:     //Initial state inidicating reset is done and ready to receive read/write transactions                                       
	              begin                                                
	                if (S_AXI_ARESETN == 1'b1)                                        
	                  begin                                       
	                    state_read <= Raddr;                                       
	                    axi_arready <= 1'b1;                                       
	                  end                                       
	                else state_read <= state_read;                                       
	              end                                       
	            Raddr:        //At this state, slave is ready to receive address along with corresponding control signals                                       
	              begin                                       
	                if (S_AXI_ARVALID && S_AXI_ARREADY)                                       
	                  begin                                       
	                    state_read <= Rdata;                                       
	                    axi_araddr <= S_AXI_ARADDR;
                    axi_rdata <= read_register(S_AXI_ARADDR[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB]);                                       
	                    axi_rvalid <= 1'b1;                                       
	                    axi_arready <= 1'b0;                                       
	                  end                                       
	                else state_read <= state_read;                                       
	              end                                       
	            Rdata:        //At this state, slave is ready to send the data packets until the number of transfers is equal to burst length                                       
	              begin                                           
	                if (S_AXI_RVALID && S_AXI_RREADY)                                       
	                  begin                                       
	                    axi_rvalid <= 1'b0;                                       
	                    axi_arready <= 1'b1;                                       
	                    state_read <= Raddr;                                       
	                  end                                       
	                else state_read <= state_read;                                       
	              end                                       
	           endcase                                       
	          end                                       
	        end                                         
	// Implement memory mapped register select and read logic generation
	   
	// Add user logic here
    wire mlp_start_write;
    assign mlp_start_write =
        S_AXI_WVALID && S_AXI_WREADY &&
        (axi_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS:ADDR_LSB] == 5'h19) &&
        S_AXI_WSTRB[0] && S_AXI_WDATA[0];
    
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            mlp_start        <= 1'b0;
            mlp_busy         <= 1'b0;
            mlp_result_valid <= 1'b0;
            mlp_result       <= 32'b0;
        end else begin
            mlp_start <= 1'b0;
    
            if (mlp_done)
                mlp_busy <= 1'b0;
    
            if (mlp_y_valid) begin
                mlp_result       <= mlp_y;
                mlp_result_valid <= 1'b1;
            end
    
            if (mlp_start_write && !mlp_busy && mlp_idle) begin
                mlp_start        <= 1'b1;
                mlp_busy         <= 1'b1;
                mlp_result_valid <= 1'b0;
            end
        end
    end

    // MSB-first Rev.2 image, cyclic factor 14, synchronous one-cycle reads.
    wire [783:0] pixels = {slv_reg0, slv_reg1, slv_reg2, slv_reg3, slv_reg4, slv_reg5, slv_reg6, slv_reg7, slv_reg8, slv_reg9, slv_reg10, slv_reg11, slv_reg12, slv_reg13, slv_reg14, slv_reg15, slv_reg16, slv_reg17, slv_reg18, slv_reg19, slv_reg20, slv_reg21, slv_reg22, slv_reg23, slv_reg24[31:16]};
    wire [5:0] x_address_0;
    wire x_ce_0;
    reg [15:0] x_q_0;
    wire [9:0] pixel_index_0 = {4'b0, x_address_0} * 10'd14 + 10'd0;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_0 <= 16'b0;
        else if (x_ce_0) begin
            if (x_address_0 < 6'd56)
                x_q_0 <= pixels[10'd783-pixel_index_0] ? 16'h4000 : 16'h0000;
            else x_q_0 <= 16'b0;
        end
    end
    wire [5:0] x_address_1;
    wire x_ce_1;
    reg [15:0] x_q_1;
    wire [9:0] pixel_index_1 = {4'b0, x_address_1} * 10'd14 + 10'd1;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_1 <= 16'b0;
        else if (x_ce_1) begin
            if (x_address_1 < 6'd56)
                x_q_1 <= pixels[10'd783-pixel_index_1] ? 16'h4000 : 16'h0000;
            else x_q_1 <= 16'b0;
        end
    end
    wire [5:0] x_address_2;
    wire x_ce_2;
    reg [15:0] x_q_2;
    wire [9:0] pixel_index_2 = {4'b0, x_address_2} * 10'd14 + 10'd2;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_2 <= 16'b0;
        else if (x_ce_2) begin
            if (x_address_2 < 6'd56)
                x_q_2 <= pixels[10'd783-pixel_index_2] ? 16'h4000 : 16'h0000;
            else x_q_2 <= 16'b0;
        end
    end
    wire [5:0] x_address_3;
    wire x_ce_3;
    reg [15:0] x_q_3;
    wire [9:0] pixel_index_3 = {4'b0, x_address_3} * 10'd14 + 10'd3;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_3 <= 16'b0;
        else if (x_ce_3) begin
            if (x_address_3 < 6'd56)
                x_q_3 <= pixels[10'd783-pixel_index_3] ? 16'h4000 : 16'h0000;
            else x_q_3 <= 16'b0;
        end
    end
    wire [5:0] x_address_4;
    wire x_ce_4;
    reg [15:0] x_q_4;
    wire [9:0] pixel_index_4 = {4'b0, x_address_4} * 10'd14 + 10'd4;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_4 <= 16'b0;
        else if (x_ce_4) begin
            if (x_address_4 < 6'd56)
                x_q_4 <= pixels[10'd783-pixel_index_4] ? 16'h4000 : 16'h0000;
            else x_q_4 <= 16'b0;
        end
    end
    wire [5:0] x_address_5;
    wire x_ce_5;
    reg [15:0] x_q_5;
    wire [9:0] pixel_index_5 = {4'b0, x_address_5} * 10'd14 + 10'd5;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_5 <= 16'b0;
        else if (x_ce_5) begin
            if (x_address_5 < 6'd56)
                x_q_5 <= pixels[10'd783-pixel_index_5] ? 16'h4000 : 16'h0000;
            else x_q_5 <= 16'b0;
        end
    end
    wire [5:0] x_address_6;
    wire x_ce_6;
    reg [15:0] x_q_6;
    wire [9:0] pixel_index_6 = {4'b0, x_address_6} * 10'd14 + 10'd6;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_6 <= 16'b0;
        else if (x_ce_6) begin
            if (x_address_6 < 6'd56)
                x_q_6 <= pixels[10'd783-pixel_index_6] ? 16'h4000 : 16'h0000;
            else x_q_6 <= 16'b0;
        end
    end
    wire [5:0] x_address_7;
    wire x_ce_7;
    reg [15:0] x_q_7;
    wire [9:0] pixel_index_7 = {4'b0, x_address_7} * 10'd14 + 10'd7;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_7 <= 16'b0;
        else if (x_ce_7) begin
            if (x_address_7 < 6'd56)
                x_q_7 <= pixels[10'd783-pixel_index_7] ? 16'h4000 : 16'h0000;
            else x_q_7 <= 16'b0;
        end
    end
    wire [5:0] x_address_8;
    wire x_ce_8;
    reg [15:0] x_q_8;
    wire [9:0] pixel_index_8 = {4'b0, x_address_8} * 10'd14 + 10'd8;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_8 <= 16'b0;
        else if (x_ce_8) begin
            if (x_address_8 < 6'd56)
                x_q_8 <= pixels[10'd783-pixel_index_8] ? 16'h4000 : 16'h0000;
            else x_q_8 <= 16'b0;
        end
    end
    wire [5:0] x_address_9;
    wire x_ce_9;
    reg [15:0] x_q_9;
    wire [9:0] pixel_index_9 = {4'b0, x_address_9} * 10'd14 + 10'd9;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_9 <= 16'b0;
        else if (x_ce_9) begin
            if (x_address_9 < 6'd56)
                x_q_9 <= pixels[10'd783-pixel_index_9] ? 16'h4000 : 16'h0000;
            else x_q_9 <= 16'b0;
        end
    end
    wire [5:0] x_address_10;
    wire x_ce_10;
    reg [15:0] x_q_10;
    wire [9:0] pixel_index_10 = {4'b0, x_address_10} * 10'd14 + 10'd10;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_10 <= 16'b0;
        else if (x_ce_10) begin
            if (x_address_10 < 6'd56)
                x_q_10 <= pixels[10'd783-pixel_index_10] ? 16'h4000 : 16'h0000;
            else x_q_10 <= 16'b0;
        end
    end
    wire [5:0] x_address_11;
    wire x_ce_11;
    reg [15:0] x_q_11;
    wire [9:0] pixel_index_11 = {4'b0, x_address_11} * 10'd14 + 10'd11;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_11 <= 16'b0;
        else if (x_ce_11) begin
            if (x_address_11 < 6'd56)
                x_q_11 <= pixels[10'd783-pixel_index_11] ? 16'h4000 : 16'h0000;
            else x_q_11 <= 16'b0;
        end
    end
    wire [5:0] x_address_12;
    wire x_ce_12;
    reg [15:0] x_q_12;
    wire [9:0] pixel_index_12 = {4'b0, x_address_12} * 10'd14 + 10'd12;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_12 <= 16'b0;
        else if (x_ce_12) begin
            if (x_address_12 < 6'd56)
                x_q_12 <= pixels[10'd783-pixel_index_12] ? 16'h4000 : 16'h0000;
            else x_q_12 <= 16'b0;
        end
    end
    wire [5:0] x_address_13;
    wire x_ce_13;
    reg [15:0] x_q_13;
    wire [9:0] pixel_index_13 = {4'b0, x_address_13} * 10'd14 + 10'd13;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) x_q_13 <= 16'b0;
        else if (x_ce_13) begin
            if (x_address_13 < 6'd56)
                x_q_13 <= pixels[10'd783-pixel_index_13] ? 16'h4000 : 16'h0000;
            else x_q_13 <= 16'b0;
        end
    end
    MLP mlp(
        .ap_clk(S_AXI_ACLK),
        .ap_rst(~S_AXI_ARESETN),
        .ap_start(mlp_start),
        .ap_done(mlp_done),
        .ap_idle(mlp_idle),
        .ap_ready(mlp_ready),
        .y(mlp_y),
        .y_ap_vld(mlp_y_valid),
        .X_0_address0(x_address_0),
        .X_0_ce0(x_ce_0),
        .X_0_q0(x_q_0),
        .X_1_address0(x_address_1),
        .X_1_ce0(x_ce_1),
        .X_1_q0(x_q_1),
        .X_2_address0(x_address_2),
        .X_2_ce0(x_ce_2),
        .X_2_q0(x_q_2),
        .X_3_address0(x_address_3),
        .X_3_ce0(x_ce_3),
        .X_3_q0(x_q_3),
        .X_4_address0(x_address_4),
        .X_4_ce0(x_ce_4),
        .X_4_q0(x_q_4),
        .X_5_address0(x_address_5),
        .X_5_ce0(x_ce_5),
        .X_5_q0(x_q_5),
        .X_6_address0(x_address_6),
        .X_6_ce0(x_ce_6),
        .X_6_q0(x_q_6),
        .X_7_address0(x_address_7),
        .X_7_ce0(x_ce_7),
        .X_7_q0(x_q_7),
        .X_8_address0(x_address_8),
        .X_8_ce0(x_ce_8),
        .X_8_q0(x_q_8),
        .X_9_address0(x_address_9),
        .X_9_ce0(x_ce_9),
        .X_9_q0(x_q_9),
        .X_10_address0(x_address_10),
        .X_10_ce0(x_ce_10),
        .X_10_q0(x_q_10),
        .X_11_address0(x_address_11),
        .X_11_ce0(x_ce_11),
        .X_11_q0(x_q_11),
        .X_12_address0(x_address_12),
        .X_12_ce0(x_ce_12),
        .X_12_q0(x_q_12),
        .X_13_address0(x_address_13),
        .X_13_ce0(x_ce_13),
        .X_13_q0(x_q_13)
    );
endmodule
