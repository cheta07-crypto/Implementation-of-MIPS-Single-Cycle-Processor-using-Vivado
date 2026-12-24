`timescale 1ns / 1ps


module datamem(
input [31:0] a, 
input [31:0] wd,
input we,clk,
output [31:0] rd
    );
    reg [31:0] RAM[63:0];
    assign rd = RAM[a];
    always@(posedge clk) 
    if(we) RAM[a] <= wd;
endmodule
