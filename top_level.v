`timescale 1ns / 1ps

module top_level(input clk,input reset,
output [31:0] output_pc);

//PC
wire [31:0] PC, PC_Dash,PCPlus4,PCBranch,SignImm;
wire [31:0] Instr;
wire PCSrc;
assign PCPlus4 = PC + 1;
assign SignImm = {{16{Instr[15]}},Instr[15:0]};
assign PCBranch = {SignImm[29:0],2'b00} + PCPlus4;
assign PC_Dash = PCSrc ? PCBranch : PCPlus4;
pc pc(clk,reset,PC_Dash,PC);
assign output_pc = PC;
// Instr Mem
instrmemory instrmem(PC,Instr);


//Control Unit
wire MemtoReg,MemWrite,Branch,ALUSrc,RegDst,RegWrite;
wire [2:0] ALUControl;
controlunit cu(Instr[31:26],Instr[5:0],MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite,ALUControl);

//Reg FIle and ALU
wire [4:0] WriteReg;
wire [31:0] Result,SrcA,WriteData,SrcB,ALUResult;
wire Zero;
assign WriteReg = RegDst ? Instr[15:11] : Instr[20:16];
assign SrcB = ALUSrc ? SignImm : WriteData;
assign PCSrc = Zero&Branch;
regfile rf(clk,RegWrite,Instr[25:21],Instr[20:16],WriteReg,Result,SrcA,WriteData);
alu alu(SrcA,SrcB,ALUControl,ALUResult,Zero);

//Data Memory
wire [31:0] ReadData;
datamem dm(ALUResult,WriteData,MemWrite,clk,ReadData);
assign Result = MemtoReg ? ReadData : ALUResult;
endmodule
