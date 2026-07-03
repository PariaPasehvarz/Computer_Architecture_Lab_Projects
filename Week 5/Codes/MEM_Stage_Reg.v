`timescale 1ns / 1ns

module MEM_Stage_reg(
    input clk,
    input rst,
    input freeze,
    input flush,
    input WB_EN_regin,
    input MEM_R_EN_regin,
    input [31:0] ALU_Res_regin,
    input [31:0] Mem_data_regin,
    input [3:0] Dest_regin,
    output WB_EN_regout,
    output MEM_R_EN_regout,
    output [31:0] ALU_Res_regout,
    output [31:0] Mem_data_regout,
    output [3:0] Dest_regout
    );
    RegisterNbit #(1) WB_EN_reg(clk, rst, freeze, flush, WB_EN_regin, WB_EN_regout);
    RegisterNbit #(1) MEM_R_EN_reg(clk, rst, freeze, flush, MEM_R_EN_regin, MEM_R_EN_regout);
    RegisterNbit #(32) ALU_Res_reg(clk, rst, freeze, flush, ALU_Res_regin, ALU_Res_regout);
    RegisterNbit #(32) Mem_data_reg(clk, rst, freeze, flush, Mem_data_regin, Mem_data_regout);
    RegisterNbit #(4) Dest_reg(clk, rst, freeze, flush, Dest_regin, Dest_regout);
endmodule
