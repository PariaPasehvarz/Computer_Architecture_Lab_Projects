`timescale 1ns / 1ns

module ARM (
    input clk, rst
);
    wire freeze = 1'b0;   
    wire flush = 1'b0;         
    wire Branch_taken = 1'b0;
    wire [31:0] BranchAddr = 32'b0;

    wire [31:0] PC_if, Instruction_if;     
    wire [31:0] PC_id, Instruction_id;     
    
    wire [31:0] PC_id_out, Val_Rn, Val_Rm;    
    wire [31:0] PC_ex, PC_ex_out;
    wire [31:0] PC_mem, PC_mem_out;   
    wire [31:0] PC_wb, PC_wb_out;   
    wire [31:0] PC_final;

    wire WB_EN, MEM_R_EN, MEM_W_EN, B, S, Two_src, imm;
    wire [11:0] Shift_operand;
    wire [23:0] Signed_imm_24;
    wire [3:0] Dest,EXE_CMD, src_1, src_2;

    wire [31:0] PCIDout_regOut, Val_Rn_regOut, Val_Rm_regOut;
    wire WB_EN_regOut, MEM_R_EN_regOut, MEM_W_EN_regOut, B_regOut, S_regOut, Two_src_regOut, imm_regOut;
    wire [11:0] Shift_operand_regOut;
    wire [23:0] Signed_imm_24_regOut;
    wire [3:0] Dest_regOut,EXE_CMD_regOut, src_2_regOut;

    wire [31:0] PCIDout_regOut2, Val_Rn_regOut2, Val_Rm_regOut2;
    wire WB_EN_regOut2, MEM_R_EN_regOut2, MEM_W_EN_regOut2, B_regOut2, S_regOut2, Two_src_regOut2, imm_regOut2;
    wire [11:0] Shift_operand_regOut2;
    wire [23:0] Signed_imm_24_regOut2;
    wire [3:0] Dest_regOut2,EXE_CMD_regOut2, src_2_regOut2;

    IF_Stage if_stage (
        .clk(clk), .rst(rst),
        .freeze(freeze), .Branch_taken(Branch_taken),
        .BranchAddr(BranchAddr),
        .PC(PC_if),
        .Instruction(Instruction_if)
    );

    IF_Stage_Reg if_id_reg (
        .clk(clk), .rst(rst),
        .freeze(freeze), .flush(flush),
        .PC_in(PC_if),
        .Instruction_in(Instruction_if),
        .PC(PC_id),
        .Instruction(Instruction_id)
    );

    ID_Stage id_stage (
    .clk(clk),
    .rst(rst),
    .PCIDin(PC_id),
    .InstIDin(Instruction_id),
    .WB_Dest(4'd0),
    .Result_WB(32'd0),
    .writeBackEN(1'b0),
    .Hazard(1'b0),
    .SR(4'd0),
    .PCIDout(PC_id_out),
    .WB_EN(WB_EN),
    .MEM_R_EN(MEM_R_EN),
    .MEM_W_EN(MEM_W_EN),
    .EXE_CMD(EXE_CMD),
    .B(B),
    .S(S),
    .Val_Rn(Val_Rn),
    .Val_Rm(Val_Rm),
    .Shift_operand(Shift_operand),
    .imm(imm),
    .Signed_imm_24(Signed_imm_24),
    .Dest(Dest),
    .src_1(src_1),
    .src_2(src_2),
    .Two_src(Two_src)
    );

    ID_Stage_Reg id_ex_reg (
    .clk(clk),
    .rst(rst),
    .freeze(freeze),
    .flush(flush),
    .PCIDout(PC_id_out),
    .WB_EN(WB_EN),
    .MEM_R_EN(MEM_R_EN),
    .MEM_W_EN(MEM_W_EN),
    .EXE_CMD(EXE_CMD),
    .B(B),
    .S(S),
    .Val_Rn(Val_Rn),
    .Val_Rm(Val_Rm),
    .Shift_operand(Shift_operand),
    .imm(imm),
    .Signed_imm_24(Signed_imm_24),
    .Dest(Dest),
    .PCIDout_regOut(PCIDout_regOut),
    .WB_EN_regOut(WB_EN_regOut),
    .MEM_R_EN_regOut(MEM_R_EN_regOut),
    .MEM_W_EN_regOut(MEM_W_EN_regOut),
    .EXE_CMD_regOut(EXE_CMD_regOut),
    .B_regOut(B_regOut),
    .S_regOut(S_regOut),
    .Val_Rn_regOut(Val_Rn_regOut),
    .Val_Rm_regOut(Val_Rm_regOut),
    .Shift_operand_regOut(Shift_operand_regOut),
    .imm_regOut(imm_regOut),
    .Signed_imm_24_regOut(Signed_imm_24_regOut),
    .Dest_regOut(Dest_regOut)
    );

    EXE_Stage ex_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_ex),
        .PC(PC_ex_out) 
    );

    EXE_Stage_Reg ex_mem_reg (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_ex_out),
        .PC(PC_mem)
    );

    MEM_Stage mem_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_mem),
        .PC(PC_mem_out) 
    );

    MEM_Stage_Reg mem_wb_reg (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_mem_out),
        .PC(PC_wb)
    );

    WB_Stage wb_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_wb),
        .PC(PC_wb_out) 
    );

    WB_Stage_Reg wb_reg (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_wb_out),
        .PC(PC_final)
    );

endmodule