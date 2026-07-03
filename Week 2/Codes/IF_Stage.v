`timescale 1ns / 1ns

module IF_Stage (
    input clk, rst, freeze, Branch_taken,
    input [31:0] BranchAddr,
    output [31:0] PC, Instruction
);
    wire [31:0] PC_plus_1, next_PC, inst_mem_out;

    Multiplexer pc_mux (
        .A(PC_plus_1),
        .B(BranchAddr),
        .sel(Branch_taken),
        .Y(next_PC)
    );
    
    PC pc_reg (
        .clk(clk),
        .rst(rst),
        .freeze(freeze),
        .PC_in(next_PC),
        .PC(PC)
    );

    Adder pc_adder (
        .A(PC),
        .B(32'd1),
        .Sum(PC_plus_1)
    );

    instruction_mem inst_mem (
        .addr(PC[10:0]),     
        .instruction(inst_mem_out)
    );

    assign Instruction = inst_mem_out;
endmodule