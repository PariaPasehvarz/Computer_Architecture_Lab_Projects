`timescale 1ns / 1ns

module EXE_Stage_Reg (
    input clk,
    input rst,

    input WB_EN,
    input MEM_R_EN,
    input MEM_W_EN,
    input [31:0] ALU_Res,
    input [31:0] Val_Rm,
    input [3:0] Dest,
    
    output WB_EN_regOut,
    output MEM_R_EN_regOut,
    output MEM_W_EN_regOut,
    output [31:0] ALU_Res_regOut,
    output [31:0] Val_Rm_regOut,
    output [3:0] Dest_regOut
);

    wire freeze = 1'b0; 
    wire flush = 1'b0; 

    RegisterNbit #(1)  WB_ENReg(clk, rst, freeze, flush, WB_EN, WB_EN_regOut);
    RegisterNbit #(1)  MEM_R_ENReg(clk, rst, freeze, flush, MEM_R_EN, MEM_R_EN_regOut);
    RegisterNbit #(1)  MEM_W_ENReg(clk, rst, freeze, flush, MEM_W_EN, MEM_W_EN_regOut);

    RegisterNbit #(32) ALU_ResReg(clk, rst, freeze, flush, ALU_Res, ALU_Res_regOut);
    RegisterNbit #(32) Val_RmReg(clk, rst, freeze, flush, Val_Rm, Val_Rm_regOut);
    RegisterNbit #(4)  DestReg(clk, rst, freeze, flush, Dest, Dest_regOut);

endmodule