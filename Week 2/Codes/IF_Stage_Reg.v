`timescale 1ns / 1ns

module IF_Stage_Reg (
    input clk,
    input rst,
    input freeze,
    input flush,
    input [31:0] PC_in,
    input [31:0] Instruction_in,
    output [31:0] PC,
    output [31:0] Instruction
);
    RegisterNbit #(32) PC_Reg(clk, rst, freeze, flush, PC_in, PC);
    RegisterNbit #(32) Instruction_Reg(clk, rst, freeze, flush, Instruction_in, Instruction);
endmodule