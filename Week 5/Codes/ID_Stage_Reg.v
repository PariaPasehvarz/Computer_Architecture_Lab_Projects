`timescale 1ns / 1ns

module ID_Stage_Reg (
    input clk,
    input rst,
    input freeze,
    input flush,
    input [31:0] PCIDout,
    input WB_EN,
    input MEM_R_EN,
    input MEM_W_EN,
    input [3:0] EXE_CMD,
    input B,
    input S,
    input [31:0] Val_Rn,
    input [31:0] Val_Rm,
    input [11:0] Shift_operand,
    input imm,
    input  [3:0] src1,
    input  [3:0] src2,

    output [3:0] src1_regOut,
    output [3:0] src2_regOut,
    input [23:0] Signed_imm_24,
    input [3:0] Dest,
    output [31:0] PCIDout_regOut,
    output WB_EN_regOut,
    output MEM_R_EN_regOut,
    output MEM_W_EN_regOut,
    output [3:0] EXE_CMD_regOut,
    output B_regOut,
    output S_regOut,
    output [31:0] Val_Rn_regOut,
    output [31:0] Val_Rm_regOut,
    output [11:0] Shift_operand_regOut,
    output imm_regOut,
    output [23:0] Signed_imm_24_regOut,
    output [3:0] Dest_regOut
);
    RegisterNbit #(32) PC_IDSReg(clk, rst, freeze, flush, PCIDout, PCIDout_regOut);
    RegisterNbit #(1) WB_ENReg(clk, rst, freeze, flush, WB_EN, WB_EN_regOut);
    RegisterNbit #(1) MEM_R_ENReg(clk, rst, freeze, flush, MEM_R_EN, MEM_R_EN_regOut);
    RegisterNbit #(1) MEM_W_ENReg(clk, rst, freeze, flush, MEM_W_EN, MEM_W_EN_regOut);
    RegisterNbit #(4) EXE_CMDReg(clk, rst, freeze, flush, EXE_CMD, EXE_CMD_regOut);
    RegisterNbit #(1) BReg(clk, rst, freeze, flush, B, B_regOut);
    RegisterNbit #(1) SReg(clk, rst, freeze, flush, S, S_regOut);
    RegisterNbit #(32) Val_RnReg(clk, rst, freeze, flush, Val_Rn, Val_Rn_regOut);
    RegisterNbit #(32) Val_RmReg(clk, rst, freeze, flush, Val_Rm, Val_Rm_regOut);
    RegisterNbit #(12) Shift_operandReg(clk, rst, freeze, flush, Shift_operand, Shift_operand_regOut);
    RegisterNbit #(1) immReg(clk, rst, freeze, flush, imm, imm_regOut);
    RegisterNbit #(24) Signed_imm_24Reg(clk, rst, freeze, flush, Signed_imm_24, Signed_imm_24_regOut);
    RegisterNbit #(4) DestReg(clk, rst, freeze, flush, Dest, Dest_regOut);
    RegisterNbit #(4) Src1Reg(
        clk, rst, freeze, flush,
        src1,
        src1_regOut
    );

    RegisterNbit #(4) Src2Reg(
        clk, rst, freeze, flush,
        src2,
        src2_regOut
    );
endmodule