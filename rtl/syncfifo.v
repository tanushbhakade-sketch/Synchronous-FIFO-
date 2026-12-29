`timescale 1ns/1ps
module sync_fifo #(parameter FIFO_WIDTH = 8, FIFO_DEPTH = 8)
  (input clk,
   input rst,
   input en,
   input FIFO_Wr_en,
   input FIFO_Rd_en,
   input [FIFO_WIDTH - 1:0] FIFO_Wr_data,
   output reg [FIFO_WIDTH - 1:0] FIFO_Rd_data,
   output empty,
   output full);
  
  localparam FIFO_DEPTH_LOG = $clog2(FIFO_DEPTH);
  reg [FIFO_WIDTH - 1:0] mem [0:FIFO_DEPTH - 1];
  reg [FIFO_DEPTH_LOG:0] wr_ptr;
  reg [FIFO_DEPTH_LOG:0] rd_ptr;

  always@(posedge clk or posedge rst)
    begin
      if(rst)
        wr_ptr <= 0;
      else if(en && FIFO_Wr_en && !full)
        begin
          mem[wr_ptr[FIFO_DEPTH_LOG - 1:0]] <= FIFO_Wr_data;
          wr_ptr <= wr_ptr + 1'b1;
        end
    end
  
     always@(posedge clk or posedge rst)
       begin
         if(rst)
           begin
           FIFO_Rd_data <= 0;
           rd_ptr <= 0;
           end
         else if(en && FIFO_Rd_en && !empty)
           begin
             FIFO_Rd_data <= mem[rd_ptr[FIFO_DEPTH_LOG - 1:0]];
            rd_ptr <= rd_ptr + 1'b1;
       end
       end

  assign empty = (rd_ptr == wr_ptr);
  assign full = (rd_ptr == {~wr_ptr[FIFO_DEPTH_LOG], wr_ptr[FIFO_DEPTH_LOG -1:0]});

endmodule
  
      
   
