`timescale 100ns/1ps

module tb_sync_fifo();
    parameter FIFO_WIDTH = 8;
    parameter FIFO_DEPTH = 8;

    reg clk;
    reg rst;
    reg en;
    reg FIFO_Wr_en;
    reg FIFO_Rd_en;
    reg [FIFO_WIDTH - 1:0] FIFO_Wr_data;
    wire [FIFO_WIDTH - 1:0] FIFO_Rd_data;
    wire empty;
    wire full;

    sync_fifo #(
        .FIFO_WIDTH(FIFO_WIDTH),
        .FIFO_DEPTH(FIFO_DEPTH)
    ) uut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .FIFO_Wr_en(FIFO_Wr_en),
        .FIFO_Rd_en(FIFO_Rd_en),
        .FIFO_Wr_data(FIFO_Wr_data),
        .FIFO_Rd_data(FIFO_Rd_data),
        .empty(empty),
        .full(full)
    );

    always #5 clk = ~clk;

    initial 
      begin
        clk = 0;
        rst = 1;
        en = 0;
        FIFO_Wr_en = 0;
        FIFO_Rd_en = 0;
        FIFO_Wr_data = 0;

        #15;
        @(negedge clk);
        rst = 0; en = 1;
        $display("Empty: %b, Full: %b", empty, full);

        $display("\n---- TEST 1 : WRITING 8 ITEMS ----");
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'hA1;
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'hB2;
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'hC3;
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'hD4;
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'hE5;
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'hF6;
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'h17;
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'h28;

        @(negedge clk); 
        FIFO_Wr_en = 0;
        $display("Full status: %b", full);

        $display("\n---- TEST 2 : ATTEMPT OVERFLOW ----");
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'hFF;
        @(negedge clk); FIFO_Wr_en = 0;

        $display("\n---- TEST 3 : READING ALL ITEMS ----");
        repeat(8) 
          begin
            @(negedge clk); FIFO_Rd_en = 1;
            @(posedge clk); #1; // Wait for output to update
            $display("Read Data Output: %h", FIFO_Rd_data);
        end

        @(negedge clk); FIFO_Rd_en = 0;
        $display("Empty status: %b", empty);

        $display("\n---- TEST 4 : SIMULTANEOUS READ & WRITE ----");
        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'h77;

        @(negedge clk); FIFO_Wr_en = 1; FIFO_Wr_data = 8'h99; FIFO_Rd_en = 1;
        @(posedge clk); #1;
        $display("Simultaneous Read Output: %h (Expected: 77)", FIFO_Rd_data);

        @(negedge clk); FIFO_Wr_en = 0; FIFO_Rd_en = 0;

        #20;
        $display("\n---- SIMULATION COMPLETE ----");
        $finish;
    end
endmodule
  
  
  
