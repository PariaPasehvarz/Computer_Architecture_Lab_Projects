`timescale 1ns / 1ns

module ID_Stage (
    input clk,
    input rst,
    input [31:0] PCIDin,
    input [31:0] InstIDin,
    input [3:0] WB_Dest,
    input [31:0] Result_WB,
    input writeBackEN,
    input Hazard,
    input [3:0] SR,
    output [31:0] PCIDout,
    output WB_EN,
    output MEM_R_EN,
    output MEM_W_EN,
    output [3:0] EXE_CMD,
    output B,
    output S,
    output [31:0] Val_Rn,
    output [31:0] Val_Rm,
    output [11:0] Shift_operand,
    output imm,
    output [23:0] Signed_imm_24,
    output [3:0] Dest,
    output [3:0] src_1,
    output [3:0] src_2,
    output Two_src
);
    assign PCIDout = PCIDin;
    assign Signed_imm_24 = InstIDin[23:0];
    assign imm = InstIDin[25];
    wire [3:0] OPCode, Cond, Rn, Rd, Rm;
    wire [1:0] Mode;
    wire Sin,  MEM_R_EN_temp ,  MEM_W_EN_temp, CondOut;
    wire [8:0] ContOut;
    assign Rm = InstIDin[3:0];
    assign OPCode = InstIDin[24:21];
    assign Cond = InstIDin[31:28];
    assign Mode = InstIDin[27:26];
    assign Sin = InstIDin[20];
    assign Rn = InstIDin[19:16];
    assign Rd = InstIDin[15:12];
    assign Dest = Rd;
    assign Shift_operand = InstIDin[11:0];
    assign Two_src = ~(imm | MEM_R_EN_temp);
    assign src_1 = Rn;
    assign src_2 = MEM_W_EN_temp ? Rd : Rm;

    RegisterFile RF(
    .clk(clk),
    .rst(rst),
    .src_1(Rn),
    .src_2(src_2),
    .Dest_WB(WB_Dest),
    .Result_WB(Result_WB),
    .writeBackEN(writeBackEN),
    .reg_out_1(Val_Rn),
    .reg_out_2(Val_Rm)
    );

    ControlUnit CU(
    .S(Sin),
    .OPCode(OPCode),
    .Mode(Mode),
    .ContOut(ContOut)
    );

    assign {MEM_W_EN_temp, MEM_R_EN_temp} = ContOut[2:1];

    ConditionCheck CondCheck(
    .Cond(Cond),
    .SR(SR),
    .CondOut(CondOut)
    );
    wire mux_sel;
    assign mux_sel = ~CondOut | Hazard;
    assign {S,B,EXE_CMD, MEM_W_EN, MEM_R_EN, WB_EN} = mux_sel ? 9'd0 : ContOut;
endmodule