`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module alu(
input [31:0] SrcA,
input [31:0] SrcB,
input [2:0] ALUControl,
output reg [31:0] ALUResult,
output reg Zero
    );
    always@(*) begin
    Zero = 1'b0;
    case(ALUControl)
    
    3'b010: ALUResult = SrcA + SrcB;
    
    3'b110: begin
    ALUResult = SrcA - SrcB;
    if(!ALUResult) Zero = 1'b1;
    end
    
    3'b000:  ALUResult = SrcA & SrcB;
    
    3'b001:  ALUResult = SrcA | SrcB;
    
    3'b111: ALUResult = (SrcA<SrcB) ? 32'b1 : 32'b0;
    
    default: ALUResult = 32'bx;
    endcase
    end
endmodule
