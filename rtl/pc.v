`timescale 1ns / 1ps


module pc(
input clk,
input reset,
input [31:0] PC_dash,
output reg [31:0] PC
    );
    always@(posedge clk) begin
    if(reset || PC == 31'd63) PC <= 0;
    else
    PC <= PC_dash;
    end
endmodule
