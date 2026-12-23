`timescale 1ns / 1ps

module instrmemory(
input [31:0] PC,
output [31:0] Instr
    );
    reg [31:0] RAM[63:0];
    initial 
    begin
    $readmemh("memfile.dat", RAM,0,63);
    end
    assign Instr = RAM[PC];
endmodule   
