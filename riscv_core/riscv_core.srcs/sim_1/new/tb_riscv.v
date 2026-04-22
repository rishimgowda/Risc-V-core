`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.04.2026 21:56:56
// Design Name: 
// Module Name: tb_riscv
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb;

reg clk;
reg rst;

Pipeline_top dut (
    .clk(clk),
    .rst(rst)
);

initial begin
    clk = 0;
    forever #50 clk = ~clk;
end

initial begin
    clk = 0;
    rst = 0;      // keep reset active at start
    #20;
    rst = 1;      // release reset
end

always #50 clk = ~clk;

endmodule
