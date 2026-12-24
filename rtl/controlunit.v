`timescale 1ns / 1ps

module controlunit(
input [5:0] Op, 
input [5:0] Func,
output MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite,
output [2:0] ALUControl
    );
    reg [8:0] control;
    assign {MemtoReg, MemWrite, Branch, ALUSrc, RegDst, RegWrite,ALUControl} = control;
    always@(*) begin
    case(Op)
    
    
    //R-type 
    6'b000000: begin 
    case(Func) 
    6'b100000: control = 9'b000011010;
    6'b100010: control = 9'b000011110;
    6'b100100: control = 9'b000011000;
    6'b100101: control = 9'b000011001;
    6'b101010: control = 9'b000011111;
    default: control = 9'bxxxxxxxxx;
    endcase
    end
    
    
    //lw
    6'b100011: control = 9'b100101010;
    
    //sw
    6'b101011: control = 9'bX101X0010;
    
    //beq
    6'b000100: control = 9'bX010X0110;
    
    default: control = 9'bxxxxxxxxx;
    
    endcase
    end
endmodule
