module sync_fifo #(parameter FIFO_WIDTH = 8, FIFO_DEPTH = 8)
  (input clk,
   input rst,
   input FIFO_Wr_en,
   input FIFO_Rd_en,
   input [FIFO_WIDTH - 1:0] FIFO_Wr_data,
   output [FIFO_WIDTH - 1:0] FIFO_Rd_data,
   output empty,
   output full,
   output [$clog2(FIFO_DEPTH):0] data_count);

  reg WrEnInt;
  
  always@(posedge clk)
    begin
    if(rst)
      WrEnInt <= 1'b0;
  else if(FIFO_Wr_en && !full)
      WrEnInt <= 1'b1;
  else
      WrEnInt <= 1'b0;
    end

  

endmodule
  
      
   
