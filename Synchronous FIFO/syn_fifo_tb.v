`timescale 1ns / 1ps
module syn_fifo_tb();
reg clk, wr, rd, rst;
reg  [7:0]data_in;
wire [7:0]data_out;
wire full, empty;
integer i;
reg pass;
syn_fifo DUT (
.clk(clk),.wr(wr),
.rd(rd),.rst(rst),
.data_in(data_in),
.data_out(data_out),
.full(full),.empty(empty)
);
initial clk = 1'b0;
always #5 clk = ~clk;
//
function data_match;
    input [7:0] actual;
    input [7:0] expected;
    begin
        data_match = (actual === expected);
    end
endfunction
//
task write_fifo;
    input [7:0] din;
    begin
        @(negedge clk);
            wr = 1'b1;
            data_in = din;
        @(posedge clk);
            #1;
            wr = 1'b0;
    end
endtask
//
task read_and_check;
    input [7:0] exp_data;
    begin
        @(negedge clk);
            rd = 1'b1;
        @(posedge clk);
            #1;
            rd = 1'b0;
        if (!data_match(data_out, exp_data))
            pass = 1'b0;
    end
endtask
//
initial begin
    pass = 1'b1;
    wr = 1'b0;
    rd = 1'b0;
    data_in = 8'h00;
    rst = 1'b1;
    repeat (2) @(posedge clk);
    #1 rst = 1'b0;
    if (!empty || full)
        pass = 1'b0;
    for (i = 0; i < 32; i = i + 1)
        write_fifo(i[7:0]);
    if (!full || empty)
        pass = 1'b0;
    for (i = 0; i < 32; i = i + 1)
        read_and_check(i[7:0]);
    if (!empty || full)
        pass = 1'b0;
    #20;
    if (pass)
        $display("TEST PASSED");
    else
        $display("TEST FAILED");
$finish;
end
endmodule
