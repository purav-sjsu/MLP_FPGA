
`timescale 1 ns / 1 ps

	module mlp_wrapper_slave_lite_v1_0_S00_AXI #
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
    MLP mlp(
    .ap_clk(S_AXI_ACLK),
    .ap_start(mlp_start),
    .ap_rst(~S_AXI_ARESETN),
    .ap_done(mlp_done),
    .ap_idle(mlp_idle),
    .ap_ready(mlp_ready),
    .y(mlp_y),
    .y_ap_vld(mlp_y_valid),
.X_0({1'b0, slv_reg0[31], 14'b0}),
.X_1({1'b0, slv_reg0[30], 14'b0}),
.X_2({1'b0, slv_reg0[29], 14'b0}),
.X_3({1'b0, slv_reg0[28], 14'b0}),
.X_4({1'b0, slv_reg0[27], 14'b0}),
.X_5({1'b0, slv_reg0[26], 14'b0}),
.X_6({1'b0, slv_reg0[25], 14'b0}),
.X_7({1'b0, slv_reg0[24], 14'b0}),
.X_8({1'b0, slv_reg0[23], 14'b0}),
.X_9({1'b0, slv_reg0[22], 14'b0}),
.X_10({1'b0, slv_reg0[21], 14'b0}),
.X_11({1'b0, slv_reg0[20], 14'b0}),
.X_12({1'b0, slv_reg0[19], 14'b0}),
.X_13({1'b0, slv_reg0[18], 14'b0}),
.X_14({1'b0, slv_reg0[17], 14'b0}),
.X_15({1'b0, slv_reg0[16], 14'b0}),
.X_16({1'b0, slv_reg0[15], 14'b0}),
.X_17({1'b0, slv_reg0[14], 14'b0}),
.X_18({1'b0, slv_reg0[13], 14'b0}),
.X_19({1'b0, slv_reg0[12], 14'b0}),
.X_20({1'b0, slv_reg0[11], 14'b0}),
.X_21({1'b0, slv_reg0[10], 14'b0}),
.X_22({1'b0, slv_reg0[9], 14'b0}),
.X_23({1'b0, slv_reg0[8], 14'b0}),
.X_24({1'b0, slv_reg0[7], 14'b0}),
.X_25({1'b0, slv_reg0[6], 14'b0}),
.X_26({1'b0, slv_reg0[5], 14'b0}),
.X_27({1'b0, slv_reg0[4], 14'b0}),
.X_28({1'b0, slv_reg0[3], 14'b0}),
.X_29({1'b0, slv_reg0[2], 14'b0}),
.X_30({1'b0, slv_reg0[1], 14'b0}),
.X_31({1'b0, slv_reg0[0], 14'b0}),
.X_32({1'b0, slv_reg1[31], 14'b0}),
.X_33({1'b0, slv_reg1[30], 14'b0}),
.X_34({1'b0, slv_reg1[29], 14'b0}),
.X_35({1'b0, slv_reg1[28], 14'b0}),
.X_36({1'b0, slv_reg1[27], 14'b0}),
.X_37({1'b0, slv_reg1[26], 14'b0}),
.X_38({1'b0, slv_reg1[25], 14'b0}),
.X_39({1'b0, slv_reg1[24], 14'b0}),
.X_40({1'b0, slv_reg1[23], 14'b0}),
.X_41({1'b0, slv_reg1[22], 14'b0}),
.X_42({1'b0, slv_reg1[21], 14'b0}),
.X_43({1'b0, slv_reg1[20], 14'b0}),
.X_44({1'b0, slv_reg1[19], 14'b0}),
.X_45({1'b0, slv_reg1[18], 14'b0}),
.X_46({1'b0, slv_reg1[17], 14'b0}),
.X_47({1'b0, slv_reg1[16], 14'b0}),
.X_48({1'b0, slv_reg1[15], 14'b0}),
.X_49({1'b0, slv_reg1[14], 14'b0}),
.X_50({1'b0, slv_reg1[13], 14'b0}),
.X_51({1'b0, slv_reg1[12], 14'b0}),
.X_52({1'b0, slv_reg1[11], 14'b0}),
.X_53({1'b0, slv_reg1[10], 14'b0}),
.X_54({1'b0, slv_reg1[9], 14'b0}),
.X_55({1'b0, slv_reg1[8], 14'b0}),
.X_56({1'b0, slv_reg1[7], 14'b0}),
.X_57({1'b0, slv_reg1[6], 14'b0}),
.X_58({1'b0, slv_reg1[5], 14'b0}),
.X_59({1'b0, slv_reg1[4], 14'b0}),
.X_60({1'b0, slv_reg1[3], 14'b0}),
.X_61({1'b0, slv_reg1[2], 14'b0}),
.X_62({1'b0, slv_reg1[1], 14'b0}),
.X_63({1'b0, slv_reg1[0], 14'b0}),
.X_64({1'b0, slv_reg2[31], 14'b0}),
.X_65({1'b0, slv_reg2[30], 14'b0}),
.X_66({1'b0, slv_reg2[29], 14'b0}),
.X_67({1'b0, slv_reg2[28], 14'b0}),
.X_68({1'b0, slv_reg2[27], 14'b0}),
.X_69({1'b0, slv_reg2[26], 14'b0}),
.X_70({1'b0, slv_reg2[25], 14'b0}),
.X_71({1'b0, slv_reg2[24], 14'b0}),
.X_72({1'b0, slv_reg2[23], 14'b0}),
.X_73({1'b0, slv_reg2[22], 14'b0}),
.X_74({1'b0, slv_reg2[21], 14'b0}),
.X_75({1'b0, slv_reg2[20], 14'b0}),
.X_76({1'b0, slv_reg2[19], 14'b0}),
.X_77({1'b0, slv_reg2[18], 14'b0}),
.X_78({1'b0, slv_reg2[17], 14'b0}),
.X_79({1'b0, slv_reg2[16], 14'b0}),
.X_80({1'b0, slv_reg2[15], 14'b0}),
.X_81({1'b0, slv_reg2[14], 14'b0}),
.X_82({1'b0, slv_reg2[13], 14'b0}),
.X_83({1'b0, slv_reg2[12], 14'b0}),
.X_84({1'b0, slv_reg2[11], 14'b0}),
.X_85({1'b0, slv_reg2[10], 14'b0}),
.X_86({1'b0, slv_reg2[9], 14'b0}),
.X_87({1'b0, slv_reg2[8], 14'b0}),
.X_88({1'b0, slv_reg2[7], 14'b0}),
.X_89({1'b0, slv_reg2[6], 14'b0}),
.X_90({1'b0, slv_reg2[5], 14'b0}),
.X_91({1'b0, slv_reg2[4], 14'b0}),
.X_92({1'b0, slv_reg2[3], 14'b0}),
.X_93({1'b0, slv_reg2[2], 14'b0}),
.X_94({1'b0, slv_reg2[1], 14'b0}),
.X_95({1'b0, slv_reg2[0], 14'b0}),
.X_96({1'b0, slv_reg3[31], 14'b0}),
.X_97({1'b0, slv_reg3[30], 14'b0}),
.X_98({1'b0, slv_reg3[29], 14'b0}),
.X_99({1'b0, slv_reg3[28], 14'b0}),
.X_100({1'b0, slv_reg3[27], 14'b0}),
.X_101({1'b0, slv_reg3[26], 14'b0}),
.X_102({1'b0, slv_reg3[25], 14'b0}),
.X_103({1'b0, slv_reg3[24], 14'b0}),
.X_104({1'b0, slv_reg3[23], 14'b0}),
.X_105({1'b0, slv_reg3[22], 14'b0}),
.X_106({1'b0, slv_reg3[21], 14'b0}),
.X_107({1'b0, slv_reg3[20], 14'b0}),
.X_108({1'b0, slv_reg3[19], 14'b0}),
.X_109({1'b0, slv_reg3[18], 14'b0}),
.X_110({1'b0, slv_reg3[17], 14'b0}),
.X_111({1'b0, slv_reg3[16], 14'b0}),
.X_112({1'b0, slv_reg3[15], 14'b0}),
.X_113({1'b0, slv_reg3[14], 14'b0}),
.X_114({1'b0, slv_reg3[13], 14'b0}),
.X_115({1'b0, slv_reg3[12], 14'b0}),
.X_116({1'b0, slv_reg3[11], 14'b0}),
.X_117({1'b0, slv_reg3[10], 14'b0}),
.X_118({1'b0, slv_reg3[9], 14'b0}),
.X_119({1'b0, slv_reg3[8], 14'b0}),
.X_120({1'b0, slv_reg3[7], 14'b0}),
.X_121({1'b0, slv_reg3[6], 14'b0}),
.X_122({1'b0, slv_reg3[5], 14'b0}),
.X_123({1'b0, slv_reg3[4], 14'b0}),
.X_124({1'b0, slv_reg3[3], 14'b0}),
.X_125({1'b0, slv_reg3[2], 14'b0}),
.X_126({1'b0, slv_reg3[1], 14'b0}),
.X_127({1'b0, slv_reg3[0], 14'b0}),
.X_128({1'b0, slv_reg4[31], 14'b0}),
.X_129({1'b0, slv_reg4[30], 14'b0}),
.X_130({1'b0, slv_reg4[29], 14'b0}),
.X_131({1'b0, slv_reg4[28], 14'b0}),
.X_132({1'b0, slv_reg4[27], 14'b0}),
.X_133({1'b0, slv_reg4[26], 14'b0}),
.X_134({1'b0, slv_reg4[25], 14'b0}),
.X_135({1'b0, slv_reg4[24], 14'b0}),
.X_136({1'b0, slv_reg4[23], 14'b0}),
.X_137({1'b0, slv_reg4[22], 14'b0}),
.X_138({1'b0, slv_reg4[21], 14'b0}),
.X_139({1'b0, slv_reg4[20], 14'b0}),
.X_140({1'b0, slv_reg4[19], 14'b0}),
.X_141({1'b0, slv_reg4[18], 14'b0}),
.X_142({1'b0, slv_reg4[17], 14'b0}),
.X_143({1'b0, slv_reg4[16], 14'b0}),
.X_144({1'b0, slv_reg4[15], 14'b0}),
.X_145({1'b0, slv_reg4[14], 14'b0}),
.X_146({1'b0, slv_reg4[13], 14'b0}),
.X_147({1'b0, slv_reg4[12], 14'b0}),
.X_148({1'b0, slv_reg4[11], 14'b0}),
.X_149({1'b0, slv_reg4[10], 14'b0}),
.X_150({1'b0, slv_reg4[9], 14'b0}),
.X_151({1'b0, slv_reg4[8], 14'b0}),
.X_152({1'b0, slv_reg4[7], 14'b0}),
.X_153({1'b0, slv_reg4[6], 14'b0}),
.X_154({1'b0, slv_reg4[5], 14'b0}),
.X_155({1'b0, slv_reg4[4], 14'b0}),
.X_156({1'b0, slv_reg4[3], 14'b0}),
.X_157({1'b0, slv_reg4[2], 14'b0}),
.X_158({1'b0, slv_reg4[1], 14'b0}),
.X_159({1'b0, slv_reg4[0], 14'b0}),
.X_160({1'b0, slv_reg5[31], 14'b0}),
.X_161({1'b0, slv_reg5[30], 14'b0}),
.X_162({1'b0, slv_reg5[29], 14'b0}),
.X_163({1'b0, slv_reg5[28], 14'b0}),
.X_164({1'b0, slv_reg5[27], 14'b0}),
.X_165({1'b0, slv_reg5[26], 14'b0}),
.X_166({1'b0, slv_reg5[25], 14'b0}),
.X_167({1'b0, slv_reg5[24], 14'b0}),
.X_168({1'b0, slv_reg5[23], 14'b0}),
.X_169({1'b0, slv_reg5[22], 14'b0}),
.X_170({1'b0, slv_reg5[21], 14'b0}),
.X_171({1'b0, slv_reg5[20], 14'b0}),
.X_172({1'b0, slv_reg5[19], 14'b0}),
.X_173({1'b0, slv_reg5[18], 14'b0}),
.X_174({1'b0, slv_reg5[17], 14'b0}),
.X_175({1'b0, slv_reg5[16], 14'b0}),
.X_176({1'b0, slv_reg5[15], 14'b0}),
.X_177({1'b0, slv_reg5[14], 14'b0}),
.X_178({1'b0, slv_reg5[13], 14'b0}),
.X_179({1'b0, slv_reg5[12], 14'b0}),
.X_180({1'b0, slv_reg5[11], 14'b0}),
.X_181({1'b0, slv_reg5[10], 14'b0}),
.X_182({1'b0, slv_reg5[9], 14'b0}),
.X_183({1'b0, slv_reg5[8], 14'b0}),
.X_184({1'b0, slv_reg5[7], 14'b0}),
.X_185({1'b0, slv_reg5[6], 14'b0}),
.X_186({1'b0, slv_reg5[5], 14'b0}),
.X_187({1'b0, slv_reg5[4], 14'b0}),
.X_188({1'b0, slv_reg5[3], 14'b0}),
.X_189({1'b0, slv_reg5[2], 14'b0}),
.X_190({1'b0, slv_reg5[1], 14'b0}),
.X_191({1'b0, slv_reg5[0], 14'b0}),
.X_192({1'b0, slv_reg6[31], 14'b0}),
.X_193({1'b0, slv_reg6[30], 14'b0}),
.X_194({1'b0, slv_reg6[29], 14'b0}),
.X_195({1'b0, slv_reg6[28], 14'b0}),
.X_196({1'b0, slv_reg6[27], 14'b0}),
.X_197({1'b0, slv_reg6[26], 14'b0}),
.X_198({1'b0, slv_reg6[25], 14'b0}),
.X_199({1'b0, slv_reg6[24], 14'b0}),
.X_200({1'b0, slv_reg6[23], 14'b0}),
.X_201({1'b0, slv_reg6[22], 14'b0}),
.X_202({1'b0, slv_reg6[21], 14'b0}),
.X_203({1'b0, slv_reg6[20], 14'b0}),
.X_204({1'b0, slv_reg6[19], 14'b0}),
.X_205({1'b0, slv_reg6[18], 14'b0}),
.X_206({1'b0, slv_reg6[17], 14'b0}),
.X_207({1'b0, slv_reg6[16], 14'b0}),
.X_208({1'b0, slv_reg6[15], 14'b0}),
.X_209({1'b0, slv_reg6[14], 14'b0}),
.X_210({1'b0, slv_reg6[13], 14'b0}),
.X_211({1'b0, slv_reg6[12], 14'b0}),
.X_212({1'b0, slv_reg6[11], 14'b0}),
.X_213({1'b0, slv_reg6[10], 14'b0}),
.X_214({1'b0, slv_reg6[9], 14'b0}),
.X_215({1'b0, slv_reg6[8], 14'b0}),
.X_216({1'b0, slv_reg6[7], 14'b0}),
.X_217({1'b0, slv_reg6[6], 14'b0}),
.X_218({1'b0, slv_reg6[5], 14'b0}),
.X_219({1'b0, slv_reg6[4], 14'b0}),
.X_220({1'b0, slv_reg6[3], 14'b0}),
.X_221({1'b0, slv_reg6[2], 14'b0}),
.X_222({1'b0, slv_reg6[1], 14'b0}),
.X_223({1'b0, slv_reg6[0], 14'b0}),
.X_224({1'b0, slv_reg7[31], 14'b0}),
.X_225({1'b0, slv_reg7[30], 14'b0}),
.X_226({1'b0, slv_reg7[29], 14'b0}),
.X_227({1'b0, slv_reg7[28], 14'b0}),
.X_228({1'b0, slv_reg7[27], 14'b0}),
.X_229({1'b0, slv_reg7[26], 14'b0}),
.X_230({1'b0, slv_reg7[25], 14'b0}),
.X_231({1'b0, slv_reg7[24], 14'b0}),
.X_232({1'b0, slv_reg7[23], 14'b0}),
.X_233({1'b0, slv_reg7[22], 14'b0}),
.X_234({1'b0, slv_reg7[21], 14'b0}),
.X_235({1'b0, slv_reg7[20], 14'b0}),
.X_236({1'b0, slv_reg7[19], 14'b0}),
.X_237({1'b0, slv_reg7[18], 14'b0}),
.X_238({1'b0, slv_reg7[17], 14'b0}),
.X_239({1'b0, slv_reg7[16], 14'b0}),
.X_240({1'b0, slv_reg7[15], 14'b0}),
.X_241({1'b0, slv_reg7[14], 14'b0}),
.X_242({1'b0, slv_reg7[13], 14'b0}),
.X_243({1'b0, slv_reg7[12], 14'b0}),
.X_244({1'b0, slv_reg7[11], 14'b0}),
.X_245({1'b0, slv_reg7[10], 14'b0}),
.X_246({1'b0, slv_reg7[9], 14'b0}),
.X_247({1'b0, slv_reg7[8], 14'b0}),
.X_248({1'b0, slv_reg7[7], 14'b0}),
.X_249({1'b0, slv_reg7[6], 14'b0}),
.X_250({1'b0, slv_reg7[5], 14'b0}),
.X_251({1'b0, slv_reg7[4], 14'b0}),
.X_252({1'b0, slv_reg7[3], 14'b0}),
.X_253({1'b0, slv_reg7[2], 14'b0}),
.X_254({1'b0, slv_reg7[1], 14'b0}),
.X_255({1'b0, slv_reg7[0], 14'b0}),
.X_256({1'b0, slv_reg8[31], 14'b0}),
.X_257({1'b0, slv_reg8[30], 14'b0}),
.X_258({1'b0, slv_reg8[29], 14'b0}),
.X_259({1'b0, slv_reg8[28], 14'b0}),
.X_260({1'b0, slv_reg8[27], 14'b0}),
.X_261({1'b0, slv_reg8[26], 14'b0}),
.X_262({1'b0, slv_reg8[25], 14'b0}),
.X_263({1'b0, slv_reg8[24], 14'b0}),
.X_264({1'b0, slv_reg8[23], 14'b0}),
.X_265({1'b0, slv_reg8[22], 14'b0}),
.X_266({1'b0, slv_reg8[21], 14'b0}),
.X_267({1'b0, slv_reg8[20], 14'b0}),
.X_268({1'b0, slv_reg8[19], 14'b0}),
.X_269({1'b0, slv_reg8[18], 14'b0}),
.X_270({1'b0, slv_reg8[17], 14'b0}),
.X_271({1'b0, slv_reg8[16], 14'b0}),
.X_272({1'b0, slv_reg8[15], 14'b0}),
.X_273({1'b0, slv_reg8[14], 14'b0}),
.X_274({1'b0, slv_reg8[13], 14'b0}),
.X_275({1'b0, slv_reg8[12], 14'b0}),
.X_276({1'b0, slv_reg8[11], 14'b0}),
.X_277({1'b0, slv_reg8[10], 14'b0}),
.X_278({1'b0, slv_reg8[9], 14'b0}),
.X_279({1'b0, slv_reg8[8], 14'b0}),
.X_280({1'b0, slv_reg8[7], 14'b0}),
.X_281({1'b0, slv_reg8[6], 14'b0}),
.X_282({1'b0, slv_reg8[5], 14'b0}),
.X_283({1'b0, slv_reg8[4], 14'b0}),
.X_284({1'b0, slv_reg8[3], 14'b0}),
.X_285({1'b0, slv_reg8[2], 14'b0}),
.X_286({1'b0, slv_reg8[1], 14'b0}),
.X_287({1'b0, slv_reg8[0], 14'b0}),
.X_288({1'b0, slv_reg9[31], 14'b0}),
.X_289({1'b0, slv_reg9[30], 14'b0}),
.X_290({1'b0, slv_reg9[29], 14'b0}),
.X_291({1'b0, slv_reg9[28], 14'b0}),
.X_292({1'b0, slv_reg9[27], 14'b0}),
.X_293({1'b0, slv_reg9[26], 14'b0}),
.X_294({1'b0, slv_reg9[25], 14'b0}),
.X_295({1'b0, slv_reg9[24], 14'b0}),
.X_296({1'b0, slv_reg9[23], 14'b0}),
.X_297({1'b0, slv_reg9[22], 14'b0}),
.X_298({1'b0, slv_reg9[21], 14'b0}),
.X_299({1'b0, slv_reg9[20], 14'b0}),
.X_300({1'b0, slv_reg9[19], 14'b0}),
.X_301({1'b0, slv_reg9[18], 14'b0}),
.X_302({1'b0, slv_reg9[17], 14'b0}),
.X_303({1'b0, slv_reg9[16], 14'b0}),
.X_304({1'b0, slv_reg9[15], 14'b0}),
.X_305({1'b0, slv_reg9[14], 14'b0}),
.X_306({1'b0, slv_reg9[13], 14'b0}),
.X_307({1'b0, slv_reg9[12], 14'b0}),
.X_308({1'b0, slv_reg9[11], 14'b0}),
.X_309({1'b0, slv_reg9[10], 14'b0}),
.X_310({1'b0, slv_reg9[9], 14'b0}),
.X_311({1'b0, slv_reg9[8], 14'b0}),
.X_312({1'b0, slv_reg9[7], 14'b0}),
.X_313({1'b0, slv_reg9[6], 14'b0}),
.X_314({1'b0, slv_reg9[5], 14'b0}),
.X_315({1'b0, slv_reg9[4], 14'b0}),
.X_316({1'b0, slv_reg9[3], 14'b0}),
.X_317({1'b0, slv_reg9[2], 14'b0}),
.X_318({1'b0, slv_reg9[1], 14'b0}),
.X_319({1'b0, slv_reg9[0], 14'b0}),
.X_320({1'b0, slv_reg10[31], 14'b0}),
.X_321({1'b0, slv_reg10[30], 14'b0}),
.X_322({1'b0, slv_reg10[29], 14'b0}),
.X_323({1'b0, slv_reg10[28], 14'b0}),
.X_324({1'b0, slv_reg10[27], 14'b0}),
.X_325({1'b0, slv_reg10[26], 14'b0}),
.X_326({1'b0, slv_reg10[25], 14'b0}),
.X_327({1'b0, slv_reg10[24], 14'b0}),
.X_328({1'b0, slv_reg10[23], 14'b0}),
.X_329({1'b0, slv_reg10[22], 14'b0}),
.X_330({1'b0, slv_reg10[21], 14'b0}),
.X_331({1'b0, slv_reg10[20], 14'b0}),
.X_332({1'b0, slv_reg10[19], 14'b0}),
.X_333({1'b0, slv_reg10[18], 14'b0}),
.X_334({1'b0, slv_reg10[17], 14'b0}),
.X_335({1'b0, slv_reg10[16], 14'b0}),
.X_336({1'b0, slv_reg10[15], 14'b0}),
.X_337({1'b0, slv_reg10[14], 14'b0}),
.X_338({1'b0, slv_reg10[13], 14'b0}),
.X_339({1'b0, slv_reg10[12], 14'b0}),
.X_340({1'b0, slv_reg10[11], 14'b0}),
.X_341({1'b0, slv_reg10[10], 14'b0}),
.X_342({1'b0, slv_reg10[9], 14'b0}),
.X_343({1'b0, slv_reg10[8], 14'b0}),
.X_344({1'b0, slv_reg10[7], 14'b0}),
.X_345({1'b0, slv_reg10[6], 14'b0}),
.X_346({1'b0, slv_reg10[5], 14'b0}),
.X_347({1'b0, slv_reg10[4], 14'b0}),
.X_348({1'b0, slv_reg10[3], 14'b0}),
.X_349({1'b0, slv_reg10[2], 14'b0}),
.X_350({1'b0, slv_reg10[1], 14'b0}),
.X_351({1'b0, slv_reg10[0], 14'b0}),
.X_352({1'b0, slv_reg11[31], 14'b0}),
.X_353({1'b0, slv_reg11[30], 14'b0}),
.X_354({1'b0, slv_reg11[29], 14'b0}),
.X_355({1'b0, slv_reg11[28], 14'b0}),
.X_356({1'b0, slv_reg11[27], 14'b0}),
.X_357({1'b0, slv_reg11[26], 14'b0}),
.X_358({1'b0, slv_reg11[25], 14'b0}),
.X_359({1'b0, slv_reg11[24], 14'b0}),
.X_360({1'b0, slv_reg11[23], 14'b0}),
.X_361({1'b0, slv_reg11[22], 14'b0}),
.X_362({1'b0, slv_reg11[21], 14'b0}),
.X_363({1'b0, slv_reg11[20], 14'b0}),
.X_364({1'b0, slv_reg11[19], 14'b0}),
.X_365({1'b0, slv_reg11[18], 14'b0}),
.X_366({1'b0, slv_reg11[17], 14'b0}),
.X_367({1'b0, slv_reg11[16], 14'b0}),
.X_368({1'b0, slv_reg11[15], 14'b0}),
.X_369({1'b0, slv_reg11[14], 14'b0}),
.X_370({1'b0, slv_reg11[13], 14'b0}),
.X_371({1'b0, slv_reg11[12], 14'b0}),
.X_372({1'b0, slv_reg11[11], 14'b0}),
.X_373({1'b0, slv_reg11[10], 14'b0}),
.X_374({1'b0, slv_reg11[9], 14'b0}),
.X_375({1'b0, slv_reg11[8], 14'b0}),
.X_376({1'b0, slv_reg11[7], 14'b0}),
.X_377({1'b0, slv_reg11[6], 14'b0}),
.X_378({1'b0, slv_reg11[5], 14'b0}),
.X_379({1'b0, slv_reg11[4], 14'b0}),
.X_380({1'b0, slv_reg11[3], 14'b0}),
.X_381({1'b0, slv_reg11[2], 14'b0}),
.X_382({1'b0, slv_reg11[1], 14'b0}),
.X_383({1'b0, slv_reg11[0], 14'b0}),
.X_384({1'b0, slv_reg12[31], 14'b0}),
.X_385({1'b0, slv_reg12[30], 14'b0}),
.X_386({1'b0, slv_reg12[29], 14'b0}),
.X_387({1'b0, slv_reg12[28], 14'b0}),
.X_388({1'b0, slv_reg12[27], 14'b0}),
.X_389({1'b0, slv_reg12[26], 14'b0}),
.X_390({1'b0, slv_reg12[25], 14'b0}),
.X_391({1'b0, slv_reg12[24], 14'b0}),
.X_392({1'b0, slv_reg12[23], 14'b0}),
.X_393({1'b0, slv_reg12[22], 14'b0}),
.X_394({1'b0, slv_reg12[21], 14'b0}),
.X_395({1'b0, slv_reg12[20], 14'b0}),
.X_396({1'b0, slv_reg12[19], 14'b0}),
.X_397({1'b0, slv_reg12[18], 14'b0}),
.X_398({1'b0, slv_reg12[17], 14'b0}),
.X_399({1'b0, slv_reg12[16], 14'b0}),
.X_400({1'b0, slv_reg12[15], 14'b0}),
.X_401({1'b0, slv_reg12[14], 14'b0}),
.X_402({1'b0, slv_reg12[13], 14'b0}),
.X_403({1'b0, slv_reg12[12], 14'b0}),
.X_404({1'b0, slv_reg12[11], 14'b0}),
.X_405({1'b0, slv_reg12[10], 14'b0}),
.X_406({1'b0, slv_reg12[9], 14'b0}),
.X_407({1'b0, slv_reg12[8], 14'b0}),
.X_408({1'b0, slv_reg12[7], 14'b0}),
.X_409({1'b0, slv_reg12[6], 14'b0}),
.X_410({1'b0, slv_reg12[5], 14'b0}),
.X_411({1'b0, slv_reg12[4], 14'b0}),
.X_412({1'b0, slv_reg12[3], 14'b0}),
.X_413({1'b0, slv_reg12[2], 14'b0}),
.X_414({1'b0, slv_reg12[1], 14'b0}),
.X_415({1'b0, slv_reg12[0], 14'b0}),
.X_416({1'b0, slv_reg13[31], 14'b0}),
.X_417({1'b0, slv_reg13[30], 14'b0}),
.X_418({1'b0, slv_reg13[29], 14'b0}),
.X_419({1'b0, slv_reg13[28], 14'b0}),
.X_420({1'b0, slv_reg13[27], 14'b0}),
.X_421({1'b0, slv_reg13[26], 14'b0}),
.X_422({1'b0, slv_reg13[25], 14'b0}),
.X_423({1'b0, slv_reg13[24], 14'b0}),
.X_424({1'b0, slv_reg13[23], 14'b0}),
.X_425({1'b0, slv_reg13[22], 14'b0}),
.X_426({1'b0, slv_reg13[21], 14'b0}),
.X_427({1'b0, slv_reg13[20], 14'b0}),
.X_428({1'b0, slv_reg13[19], 14'b0}),
.X_429({1'b0, slv_reg13[18], 14'b0}),
.X_430({1'b0, slv_reg13[17], 14'b0}),
.X_431({1'b0, slv_reg13[16], 14'b0}),
.X_432({1'b0, slv_reg13[15], 14'b0}),
.X_433({1'b0, slv_reg13[14], 14'b0}),
.X_434({1'b0, slv_reg13[13], 14'b0}),
.X_435({1'b0, slv_reg13[12], 14'b0}),
.X_436({1'b0, slv_reg13[11], 14'b0}),
.X_437({1'b0, slv_reg13[10], 14'b0}),
.X_438({1'b0, slv_reg13[9], 14'b0}),
.X_439({1'b0, slv_reg13[8], 14'b0}),
.X_440({1'b0, slv_reg13[7], 14'b0}),
.X_441({1'b0, slv_reg13[6], 14'b0}),
.X_442({1'b0, slv_reg13[5], 14'b0}),
.X_443({1'b0, slv_reg13[4], 14'b0}),
.X_444({1'b0, slv_reg13[3], 14'b0}),
.X_445({1'b0, slv_reg13[2], 14'b0}),
.X_446({1'b0, slv_reg13[1], 14'b0}),
.X_447({1'b0, slv_reg13[0], 14'b0}),
.X_448({1'b0, slv_reg14[31], 14'b0}),
.X_449({1'b0, slv_reg14[30], 14'b0}),
.X_450({1'b0, slv_reg14[29], 14'b0}),
.X_451({1'b0, slv_reg14[28], 14'b0}),
.X_452({1'b0, slv_reg14[27], 14'b0}),
.X_453({1'b0, slv_reg14[26], 14'b0}),
.X_454({1'b0, slv_reg14[25], 14'b0}),
.X_455({1'b0, slv_reg14[24], 14'b0}),
.X_456({1'b0, slv_reg14[23], 14'b0}),
.X_457({1'b0, slv_reg14[22], 14'b0}),
.X_458({1'b0, slv_reg14[21], 14'b0}),
.X_459({1'b0, slv_reg14[20], 14'b0}),
.X_460({1'b0, slv_reg14[19], 14'b0}),
.X_461({1'b0, slv_reg14[18], 14'b0}),
.X_462({1'b0, slv_reg14[17], 14'b0}),
.X_463({1'b0, slv_reg14[16], 14'b0}),
.X_464({1'b0, slv_reg14[15], 14'b0}),
.X_465({1'b0, slv_reg14[14], 14'b0}),
.X_466({1'b0, slv_reg14[13], 14'b0}),
.X_467({1'b0, slv_reg14[12], 14'b0}),
.X_468({1'b0, slv_reg14[11], 14'b0}),
.X_469({1'b0, slv_reg14[10], 14'b0}),
.X_470({1'b0, slv_reg14[9], 14'b0}),
.X_471({1'b0, slv_reg14[8], 14'b0}),
.X_472({1'b0, slv_reg14[7], 14'b0}),
.X_473({1'b0, slv_reg14[6], 14'b0}),
.X_474({1'b0, slv_reg14[5], 14'b0}),
.X_475({1'b0, slv_reg14[4], 14'b0}),
.X_476({1'b0, slv_reg14[3], 14'b0}),
.X_477({1'b0, slv_reg14[2], 14'b0}),
.X_478({1'b0, slv_reg14[1], 14'b0}),
.X_479({1'b0, slv_reg14[0], 14'b0}),
.X_480({1'b0, slv_reg15[31], 14'b0}),
.X_481({1'b0, slv_reg15[30], 14'b0}),
.X_482({1'b0, slv_reg15[29], 14'b0}),
.X_483({1'b0, slv_reg15[28], 14'b0}),
.X_484({1'b0, slv_reg15[27], 14'b0}),
.X_485({1'b0, slv_reg15[26], 14'b0}),
.X_486({1'b0, slv_reg15[25], 14'b0}),
.X_487({1'b0, slv_reg15[24], 14'b0}),
.X_488({1'b0, slv_reg15[23], 14'b0}),
.X_489({1'b0, slv_reg15[22], 14'b0}),
.X_490({1'b0, slv_reg15[21], 14'b0}),
.X_491({1'b0, slv_reg15[20], 14'b0}),
.X_492({1'b0, slv_reg15[19], 14'b0}),
.X_493({1'b0, slv_reg15[18], 14'b0}),
.X_494({1'b0, slv_reg15[17], 14'b0}),
.X_495({1'b0, slv_reg15[16], 14'b0}),
.X_496({1'b0, slv_reg15[15], 14'b0}),
.X_497({1'b0, slv_reg15[14], 14'b0}),
.X_498({1'b0, slv_reg15[13], 14'b0}),
.X_499({1'b0, slv_reg15[12], 14'b0}),
.X_500({1'b0, slv_reg15[11], 14'b0}),
.X_501({1'b0, slv_reg15[10], 14'b0}),
.X_502({1'b0, slv_reg15[9], 14'b0}),
.X_503({1'b0, slv_reg15[8], 14'b0}),
.X_504({1'b0, slv_reg15[7], 14'b0}),
.X_505({1'b0, slv_reg15[6], 14'b0}),
.X_506({1'b0, slv_reg15[5], 14'b0}),
.X_507({1'b0, slv_reg15[4], 14'b0}),
.X_508({1'b0, slv_reg15[3], 14'b0}),
.X_509({1'b0, slv_reg15[2], 14'b0}),
.X_510({1'b0, slv_reg15[1], 14'b0}),
.X_511({1'b0, slv_reg15[0], 14'b0}),
.X_512({1'b0, slv_reg16[31], 14'b0}),
.X_513({1'b0, slv_reg16[30], 14'b0}),
.X_514({1'b0, slv_reg16[29], 14'b0}),
.X_515({1'b0, slv_reg16[28], 14'b0}),
.X_516({1'b0, slv_reg16[27], 14'b0}),
.X_517({1'b0, slv_reg16[26], 14'b0}),
.X_518({1'b0, slv_reg16[25], 14'b0}),
.X_519({1'b0, slv_reg16[24], 14'b0}),
.X_520({1'b0, slv_reg16[23], 14'b0}),
.X_521({1'b0, slv_reg16[22], 14'b0}),
.X_522({1'b0, slv_reg16[21], 14'b0}),
.X_523({1'b0, slv_reg16[20], 14'b0}),
.X_524({1'b0, slv_reg16[19], 14'b0}),
.X_525({1'b0, slv_reg16[18], 14'b0}),
.X_526({1'b0, slv_reg16[17], 14'b0}),
.X_527({1'b0, slv_reg16[16], 14'b0}),
.X_528({1'b0, slv_reg16[15], 14'b0}),
.X_529({1'b0, slv_reg16[14], 14'b0}),
.X_530({1'b0, slv_reg16[13], 14'b0}),
.X_531({1'b0, slv_reg16[12], 14'b0}),
.X_532({1'b0, slv_reg16[11], 14'b0}),
.X_533({1'b0, slv_reg16[10], 14'b0}),
.X_534({1'b0, slv_reg16[9], 14'b0}),
.X_535({1'b0, slv_reg16[8], 14'b0}),
.X_536({1'b0, slv_reg16[7], 14'b0}),
.X_537({1'b0, slv_reg16[6], 14'b0}),
.X_538({1'b0, slv_reg16[5], 14'b0}),
.X_539({1'b0, slv_reg16[4], 14'b0}),
.X_540({1'b0, slv_reg16[3], 14'b0}),
.X_541({1'b0, slv_reg16[2], 14'b0}),
.X_542({1'b0, slv_reg16[1], 14'b0}),
.X_543({1'b0, slv_reg16[0], 14'b0}),
.X_544({1'b0, slv_reg17[31], 14'b0}),
.X_545({1'b0, slv_reg17[30], 14'b0}),
.X_546({1'b0, slv_reg17[29], 14'b0}),
.X_547({1'b0, slv_reg17[28], 14'b0}),
.X_548({1'b0, slv_reg17[27], 14'b0}),
.X_549({1'b0, slv_reg17[26], 14'b0}),
.X_550({1'b0, slv_reg17[25], 14'b0}),
.X_551({1'b0, slv_reg17[24], 14'b0}),
.X_552({1'b0, slv_reg17[23], 14'b0}),
.X_553({1'b0, slv_reg17[22], 14'b0}),
.X_554({1'b0, slv_reg17[21], 14'b0}),
.X_555({1'b0, slv_reg17[20], 14'b0}),
.X_556({1'b0, slv_reg17[19], 14'b0}),
.X_557({1'b0, slv_reg17[18], 14'b0}),
.X_558({1'b0, slv_reg17[17], 14'b0}),
.X_559({1'b0, slv_reg17[16], 14'b0}),
.X_560({1'b0, slv_reg17[15], 14'b0}),
.X_561({1'b0, slv_reg17[14], 14'b0}),
.X_562({1'b0, slv_reg17[13], 14'b0}),
.X_563({1'b0, slv_reg17[12], 14'b0}),
.X_564({1'b0, slv_reg17[11], 14'b0}),
.X_565({1'b0, slv_reg17[10], 14'b0}),
.X_566({1'b0, slv_reg17[9], 14'b0}),
.X_567({1'b0, slv_reg17[8], 14'b0}),
.X_568({1'b0, slv_reg17[7], 14'b0}),
.X_569({1'b0, slv_reg17[6], 14'b0}),
.X_570({1'b0, slv_reg17[5], 14'b0}),
.X_571({1'b0, slv_reg17[4], 14'b0}),
.X_572({1'b0, slv_reg17[3], 14'b0}),
.X_573({1'b0, slv_reg17[2], 14'b0}),
.X_574({1'b0, slv_reg17[1], 14'b0}),
.X_575({1'b0, slv_reg17[0], 14'b0}),
.X_576({1'b0, slv_reg18[31], 14'b0}),
.X_577({1'b0, slv_reg18[30], 14'b0}),
.X_578({1'b0, slv_reg18[29], 14'b0}),
.X_579({1'b0, slv_reg18[28], 14'b0}),
.X_580({1'b0, slv_reg18[27], 14'b0}),
.X_581({1'b0, slv_reg18[26], 14'b0}),
.X_582({1'b0, slv_reg18[25], 14'b0}),
.X_583({1'b0, slv_reg18[24], 14'b0}),
.X_584({1'b0, slv_reg18[23], 14'b0}),
.X_585({1'b0, slv_reg18[22], 14'b0}),
.X_586({1'b0, slv_reg18[21], 14'b0}),
.X_587({1'b0, slv_reg18[20], 14'b0}),
.X_588({1'b0, slv_reg18[19], 14'b0}),
.X_589({1'b0, slv_reg18[18], 14'b0}),
.X_590({1'b0, slv_reg18[17], 14'b0}),
.X_591({1'b0, slv_reg18[16], 14'b0}),
.X_592({1'b0, slv_reg18[15], 14'b0}),
.X_593({1'b0, slv_reg18[14], 14'b0}),
.X_594({1'b0, slv_reg18[13], 14'b0}),
.X_595({1'b0, slv_reg18[12], 14'b0}),
.X_596({1'b0, slv_reg18[11], 14'b0}),
.X_597({1'b0, slv_reg18[10], 14'b0}),
.X_598({1'b0, slv_reg18[9], 14'b0}),
.X_599({1'b0, slv_reg18[8], 14'b0}),
.X_600({1'b0, slv_reg18[7], 14'b0}),
.X_601({1'b0, slv_reg18[6], 14'b0}),
.X_602({1'b0, slv_reg18[5], 14'b0}),
.X_603({1'b0, slv_reg18[4], 14'b0}),
.X_604({1'b0, slv_reg18[3], 14'b0}),
.X_605({1'b0, slv_reg18[2], 14'b0}),
.X_606({1'b0, slv_reg18[1], 14'b0}),
.X_607({1'b0, slv_reg18[0], 14'b0}),
.X_608({1'b0, slv_reg19[31], 14'b0}),
.X_609({1'b0, slv_reg19[30], 14'b0}),
.X_610({1'b0, slv_reg19[29], 14'b0}),
.X_611({1'b0, slv_reg19[28], 14'b0}),
.X_612({1'b0, slv_reg19[27], 14'b0}),
.X_613({1'b0, slv_reg19[26], 14'b0}),
.X_614({1'b0, slv_reg19[25], 14'b0}),
.X_615({1'b0, slv_reg19[24], 14'b0}),
.X_616({1'b0, slv_reg19[23], 14'b0}),
.X_617({1'b0, slv_reg19[22], 14'b0}),
.X_618({1'b0, slv_reg19[21], 14'b0}),
.X_619({1'b0, slv_reg19[20], 14'b0}),
.X_620({1'b0, slv_reg19[19], 14'b0}),
.X_621({1'b0, slv_reg19[18], 14'b0}),
.X_622({1'b0, slv_reg19[17], 14'b0}),
.X_623({1'b0, slv_reg19[16], 14'b0}),
.X_624({1'b0, slv_reg19[15], 14'b0}),
.X_625({1'b0, slv_reg19[14], 14'b0}),
.X_626({1'b0, slv_reg19[13], 14'b0}),
.X_627({1'b0, slv_reg19[12], 14'b0}),
.X_628({1'b0, slv_reg19[11], 14'b0}),
.X_629({1'b0, slv_reg19[10], 14'b0}),
.X_630({1'b0, slv_reg19[9], 14'b0}),
.X_631({1'b0, slv_reg19[8], 14'b0}),
.X_632({1'b0, slv_reg19[7], 14'b0}),
.X_633({1'b0, slv_reg19[6], 14'b0}),
.X_634({1'b0, slv_reg19[5], 14'b0}),
.X_635({1'b0, slv_reg19[4], 14'b0}),
.X_636({1'b0, slv_reg19[3], 14'b0}),
.X_637({1'b0, slv_reg19[2], 14'b0}),
.X_638({1'b0, slv_reg19[1], 14'b0}),
.X_639({1'b0, slv_reg19[0], 14'b0}),
.X_640({1'b0, slv_reg20[31], 14'b0}),
.X_641({1'b0, slv_reg20[30], 14'b0}),
.X_642({1'b0, slv_reg20[29], 14'b0}),
.X_643({1'b0, slv_reg20[28], 14'b0}),
.X_644({1'b0, slv_reg20[27], 14'b0}),
.X_645({1'b0, slv_reg20[26], 14'b0}),
.X_646({1'b0, slv_reg20[25], 14'b0}),
.X_647({1'b0, slv_reg20[24], 14'b0}),
.X_648({1'b0, slv_reg20[23], 14'b0}),
.X_649({1'b0, slv_reg20[22], 14'b0}),
.X_650({1'b0, slv_reg20[21], 14'b0}),
.X_651({1'b0, slv_reg20[20], 14'b0}),
.X_652({1'b0, slv_reg20[19], 14'b0}),
.X_653({1'b0, slv_reg20[18], 14'b0}),
.X_654({1'b0, slv_reg20[17], 14'b0}),
.X_655({1'b0, slv_reg20[16], 14'b0}),
.X_656({1'b0, slv_reg20[15], 14'b0}),
.X_657({1'b0, slv_reg20[14], 14'b0}),
.X_658({1'b0, slv_reg20[13], 14'b0}),
.X_659({1'b0, slv_reg20[12], 14'b0}),
.X_660({1'b0, slv_reg20[11], 14'b0}),
.X_661({1'b0, slv_reg20[10], 14'b0}),
.X_662({1'b0, slv_reg20[9], 14'b0}),
.X_663({1'b0, slv_reg20[8], 14'b0}),
.X_664({1'b0, slv_reg20[7], 14'b0}),
.X_665({1'b0, slv_reg20[6], 14'b0}),
.X_666({1'b0, slv_reg20[5], 14'b0}),
.X_667({1'b0, slv_reg20[4], 14'b0}),
.X_668({1'b0, slv_reg20[3], 14'b0}),
.X_669({1'b0, slv_reg20[2], 14'b0}),
.X_670({1'b0, slv_reg20[1], 14'b0}),
.X_671({1'b0, slv_reg20[0], 14'b0}),
.X_672({1'b0, slv_reg21[31], 14'b0}),
.X_673({1'b0, slv_reg21[30], 14'b0}),
.X_674({1'b0, slv_reg21[29], 14'b0}),
.X_675({1'b0, slv_reg21[28], 14'b0}),
.X_676({1'b0, slv_reg21[27], 14'b0}),
.X_677({1'b0, slv_reg21[26], 14'b0}),
.X_678({1'b0, slv_reg21[25], 14'b0}),
.X_679({1'b0, slv_reg21[24], 14'b0}),
.X_680({1'b0, slv_reg21[23], 14'b0}),
.X_681({1'b0, slv_reg21[22], 14'b0}),
.X_682({1'b0, slv_reg21[21], 14'b0}),
.X_683({1'b0, slv_reg21[20], 14'b0}),
.X_684({1'b0, slv_reg21[19], 14'b0}),
.X_685({1'b0, slv_reg21[18], 14'b0}),
.X_686({1'b0, slv_reg21[17], 14'b0}),
.X_687({1'b0, slv_reg21[16], 14'b0}),
.X_688({1'b0, slv_reg21[15], 14'b0}),
.X_689({1'b0, slv_reg21[14], 14'b0}),
.X_690({1'b0, slv_reg21[13], 14'b0}),
.X_691({1'b0, slv_reg21[12], 14'b0}),
.X_692({1'b0, slv_reg21[11], 14'b0}),
.X_693({1'b0, slv_reg21[10], 14'b0}),
.X_694({1'b0, slv_reg21[9], 14'b0}),
.X_695({1'b0, slv_reg21[8], 14'b0}),
.X_696({1'b0, slv_reg21[7], 14'b0}),
.X_697({1'b0, slv_reg21[6], 14'b0}),
.X_698({1'b0, slv_reg21[5], 14'b0}),
.X_699({1'b0, slv_reg21[4], 14'b0}),
.X_700({1'b0, slv_reg21[3], 14'b0}),
.X_701({1'b0, slv_reg21[2], 14'b0}),
.X_702({1'b0, slv_reg21[1], 14'b0}),
.X_703({1'b0, slv_reg21[0], 14'b0}),
.X_704({1'b0, slv_reg22[31], 14'b0}),
.X_705({1'b0, slv_reg22[30], 14'b0}),
.X_706({1'b0, slv_reg22[29], 14'b0}),
.X_707({1'b0, slv_reg22[28], 14'b0}),
.X_708({1'b0, slv_reg22[27], 14'b0}),
.X_709({1'b0, slv_reg22[26], 14'b0}),
.X_710({1'b0, slv_reg22[25], 14'b0}),
.X_711({1'b0, slv_reg22[24], 14'b0}),
.X_712({1'b0, slv_reg22[23], 14'b0}),
.X_713({1'b0, slv_reg22[22], 14'b0}),
.X_714({1'b0, slv_reg22[21], 14'b0}),
.X_715({1'b0, slv_reg22[20], 14'b0}),
.X_716({1'b0, slv_reg22[19], 14'b0}),
.X_717({1'b0, slv_reg22[18], 14'b0}),
.X_718({1'b0, slv_reg22[17], 14'b0}),
.X_719({1'b0, slv_reg22[16], 14'b0}),
.X_720({1'b0, slv_reg22[15], 14'b0}),
.X_721({1'b0, slv_reg22[14], 14'b0}),
.X_722({1'b0, slv_reg22[13], 14'b0}),
.X_723({1'b0, slv_reg22[12], 14'b0}),
.X_724({1'b0, slv_reg22[11], 14'b0}),
.X_725({1'b0, slv_reg22[10], 14'b0}),
.X_726({1'b0, slv_reg22[9], 14'b0}),
.X_727({1'b0, slv_reg22[8], 14'b0}),
.X_728({1'b0, slv_reg22[7], 14'b0}),
.X_729({1'b0, slv_reg22[6], 14'b0}),
.X_730({1'b0, slv_reg22[5], 14'b0}),
.X_731({1'b0, slv_reg22[4], 14'b0}),
.X_732({1'b0, slv_reg22[3], 14'b0}),
.X_733({1'b0, slv_reg22[2], 14'b0}),
.X_734({1'b0, slv_reg22[1], 14'b0}),
.X_735({1'b0, slv_reg22[0], 14'b0}),
.X_736({1'b0, slv_reg23[31], 14'b0}),
.X_737({1'b0, slv_reg23[30], 14'b0}),
.X_738({1'b0, slv_reg23[29], 14'b0}),
.X_739({1'b0, slv_reg23[28], 14'b0}),
.X_740({1'b0, slv_reg23[27], 14'b0}),
.X_741({1'b0, slv_reg23[26], 14'b0}),
.X_742({1'b0, slv_reg23[25], 14'b0}),
.X_743({1'b0, slv_reg23[24], 14'b0}),
.X_744({1'b0, slv_reg23[23], 14'b0}),
.X_745({1'b0, slv_reg23[22], 14'b0}),
.X_746({1'b0, slv_reg23[21], 14'b0}),
.X_747({1'b0, slv_reg23[20], 14'b0}),
.X_748({1'b0, slv_reg23[19], 14'b0}),
.X_749({1'b0, slv_reg23[18], 14'b0}),
.X_750({1'b0, slv_reg23[17], 14'b0}),
.X_751({1'b0, slv_reg23[16], 14'b0}),
.X_752({1'b0, slv_reg23[15], 14'b0}),
.X_753({1'b0, slv_reg23[14], 14'b0}),
.X_754({1'b0, slv_reg23[13], 14'b0}),
.X_755({1'b0, slv_reg23[12], 14'b0}),
.X_756({1'b0, slv_reg23[11], 14'b0}),
.X_757({1'b0, slv_reg23[10], 14'b0}),
.X_758({1'b0, slv_reg23[9], 14'b0}),
.X_759({1'b0, slv_reg23[8], 14'b0}),
.X_760({1'b0, slv_reg23[7], 14'b0}),
.X_761({1'b0, slv_reg23[6], 14'b0}),
.X_762({1'b0, slv_reg23[5], 14'b0}),
.X_763({1'b0, slv_reg23[4], 14'b0}),
.X_764({1'b0, slv_reg23[3], 14'b0}),
.X_765({1'b0, slv_reg23[2], 14'b0}),
.X_766({1'b0, slv_reg23[1], 14'b0}),
.X_767({1'b0, slv_reg23[0], 14'b0}),
.X_768({1'b0, slv_reg24[31], 14'b0}),
.X_769({1'b0, slv_reg24[30], 14'b0}),
.X_770({1'b0, slv_reg24[29], 14'b0}),
.X_771({1'b0, slv_reg24[28], 14'b0}),
.X_772({1'b0, slv_reg24[27], 14'b0}),
.X_773({1'b0, slv_reg24[26], 14'b0}),
.X_774({1'b0, slv_reg24[25], 14'b0}),
.X_775({1'b0, slv_reg24[24], 14'b0}),
.X_776({1'b0, slv_reg24[23], 14'b0}),
.X_777({1'b0, slv_reg24[22], 14'b0}),
.X_778({1'b0, slv_reg24[21], 14'b0}),
.X_779({1'b0, slv_reg24[20], 14'b0}),
.X_780({1'b0, slv_reg24[19], 14'b0}),
.X_781({1'b0, slv_reg24[18], 14'b0}),
.X_782({1'b0, slv_reg24[17], 14'b0}),
.X_783({1'b0, slv_reg24[16], 14'b0})
    );
	// User logic ends

	endmodule
