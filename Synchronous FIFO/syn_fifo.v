`timescale 1ns / 1ps
module syn_fifo #(
parameter DATA_WIDTH = 8,
DEPTH = 32
)(
input clk, wr, rd, rst,
input [DATA_WIDTH-1:0] data_in,
output reg [DATA_WIDTH-1:0] data_out,
output full, empty
);
localparam ADDR_WIDTH = $clog2(DEPTH);
reg [DATA_WIDTH-1:0] fifo[DEPTH-1:0];       
reg [ADDR_WIDTH:0] wr_ptr, rd_ptr;  
always @(posedge clk) begin
    if (rst) begin
        wr_ptr <= 0;
        rd_ptr <= 0;
        data_out <= 0;
    end else begin
        if (wr && !full) begin
            fifo[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1;
        end
        if (rd && !empty) begin
            data_out <= fifo[rd_ptr];
            rd_ptr <= rd_ptr + 1;
        end
    end
end
assign full = ((wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]) && (wr_ptr[ADDR_WIDTH] != rd_ptr[ADDR_WIDTH]));
assign empty = ((wr_ptr == rd_ptr));
endmodule
