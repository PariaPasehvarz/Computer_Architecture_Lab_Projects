`timescale 1ns / 1ns

module ARM (
    input clk, rst
);
    wire freeze = 1'b0;   
    wire Branch_taken;
    wire [31:0] Branch_Addr;

    wire [31:0] IF_PC, IF_Instruction;     
    
    wire [31:0] ID_PC, ID_Instruction;     
    wire [31:0] ID_PC_out, ID_Val_Rn, ID_Val_Rm;    
    wire [31:0] ID_Signed_imm_24;
    wire [11:0] ID_Shift_operand;
    wire [3:0]  ID_Dest, ID_EXE_CMD, ID_src_1, ID_src_2;
    wire        ID_WB_EN, ID_MEM_R_EN, ID_MEM_W_EN, ID_B, ID_S, ID_Two_src, ID_imm;

    wire [31:0] EXE_PC, EXE_Val_Rn, EXE_Val_Rm;
    wire [31:0] EXE_Signed_imm_24;
    wire [11:0] EXE_Shift_operand;
    wire [3:0]  EXE_Dest, EXE_CMD;
    wire        EXE_WB_EN, EXE_MEM_R_EN, EXE_MEM_W_EN, EXE_B, EXE_S, EXE_imm;

    wire [31:0] EXE_ALU_Res, EXE_Val_Rm_For_Mem;
    wire [3:0]  EXE_Dest_Out, EXE_Status;
    wire        EXE_WB_EN_Out, EXE_MEM_R_EN_Out, EXE_MEM_W_EN_Out;

    wire MEM_WB_EN, MEM_MEM_R_EN, MEM_MEM_W_EN;
    wire [31:0] MEM_ALU_Res, MEM_Val_Rm;
    wire [3:0]  MEM_Dest;

    IF_Stage if_stage (
        .clk(clk), .rst(rst),
        .freeze(freeze), .Branch_taken(Branch_taken),
        .BranchAddr(Branch_Addr),
        .PC(IF_PC),
        .Instruction(IF_Instruction)
    );

    IF_Stage_Reg if_id_reg (
        .clk(clk), .rst(rst),
        .freeze(freeze), .flush(Branch_taken),
        .PC_in(IF_PC), .Instruction_in(IF_Instruction),
        .PC(ID_PC), .Instruction(ID_Instruction)
    );

    ID_Stage id_stage (
        .clk(clk), .rst(rst),
        .PCIDin(ID_PC), .InstIDin(ID_Instruction),
        .WB_Dest(4'd0), .Result_WB(32'd0), .writeBackEN(1'b0), 
        .Hazard(1'b0), .SR(EXE_Status),
        .PCIDout(ID_PC_out),
        .WB_EN(ID_WB_EN), .MEM_R_EN(ID_MEM_R_EN), .MEM_W_EN(ID_MEM_W_EN),
        .EXE_CMD(ID_EXE_CMD), .B(ID_B), .S(ID_S),
        .Val_Rn(ID_Val_Rn), .Val_Rm(ID_Val_Rm),
        .Shift_operand(ID_Shift_operand), .imm(ID_imm),
        .Signed_imm_24(ID_Signed_imm_24), .Dest(ID_Dest),
        .src_1(ID_src_1), .src_2(ID_src_2), .Two_src(ID_Two_src)
    );

    ID_Stage_Reg id_ex_reg (
        .clk(clk), .rst(rst),
        .freeze(freeze), .flush(Branch_taken),
        .PCIDout(ID_PC_out), .WB_EN(ID_WB_EN), .MEM_R_EN(ID_MEM_R_EN),
        .MEM_W_EN(ID_MEM_W_EN), .EXE_CMD(ID_EXE_CMD), .B(ID_B), .S(ID_S),
        .Val_Rn(ID_Val_Rn), .Val_Rm(ID_Val_Rm),
        .Shift_operand(ID_Shift_operand), .imm(ID_imm),
        .Signed_imm_24(ID_Signed_imm_24), .Dest(ID_Dest),

        .PCIDout_regOut(EXE_PC), .WB_EN_regOut(EXE_WB_EN),
        .MEM_R_EN_regOut(EXE_MEM_R_EN), .MEM_W_EN_regOut(EXE_MEM_W_EN),
        .EXE_CMD_regOut(EXE_CMD), .B_regOut(EXE_B), .S_regOut(EXE_S),
        .Val_Rn_regOut(EXE_Val_Rn), .Val_Rm_regOut(EXE_Val_Rm),
        .Shift_operand_regOut(EXE_Shift_operand), .imm_regOut(EXE_imm),
        .Signed_imm_24_regOut(EXE_Signed_imm_24), .Dest_regOut(EXE_Dest)
    );

    ExeStage ex_stage (
        .clk(clk), .rst(rst), 
        .ID_EXE_PC(EXE_PC),
        .ID_EXE_Val_Rn(EXE_Val_Rn), 
        .ID_EXE_Val_Rm(EXE_Val_Rm), 
        .ID_EXE_Shift_op(EXE_Shift_operand),  
        .ID_EXE_Sign_imm24(EXE_Signed_imm_24),
        .ID_EXE_EXE_CMD(EXE_CMD),
        .ID_EXE_Dest_Reg(EXE_Dest),
        .ID_EXE_I_bit(EXE_imm), 
        .ID_EXE_S_bit(EXE_S),       
        .ID_EXE_B_bit(EXE_B),      
        .ID_EXE_MEM_R_EN(EXE_MEM_R_EN), 
        .ID_EXE_MEM_W_EN(EXE_MEM_W_EN), 
        .ID_EXE_WB_EN(EXE_WB_EN), 

        .EXE_MEM_ALU_Res(EXE_ALU_Res),
        .EXE_MEM_Val_Rm(EXE_Val_Rm_For_Mem),
        .EXE_MEM_Dest_Reg(EXE_Dest_Out),
        .EXE_MEM_MEM_R_EN(EXE_MEM_R_EN_Out),
        .EXE_MEM_MEM_W_EN(EXE_MEM_W_EN_Out), 
        .EXE_MEM_WB_EN(EXE_WB_EN_Out), 
        .Branch_Addr(Branch_Addr),
        .Current_Status(EXE_Status), 
        .Branch_Tacken(Branch_taken) 
    );

    EXE_Stage_Reg ex_mem_reg (
        .clk(clk), .rst(rst),
        
        .WB_EN_in(EXE_WB_EN_Out),
        .MEM_R_EN_in(EXE_MEM_R_EN_Out),
        .MEM_W_EN_in(EXE_MEM_W_EN_Out),
        .ALU_Res_in(EXE_ALU_Res),
        .Val_Rm_in(EXE_Val_Rm_For_Mem),
        .Dest_Reg_in(EXE_Dest_Out),

        .WB_EN(MEM_WB_EN),
        .MEM_R_EN(MEM_MEM_R_EN),
        .MEM_W_EN(MEM_MEM_W_EN),
        .ALU_Res(MEM_ALU_Res),
        .Val_Rm(MEM_Val_Rm),
        .Dest_Reg(MEM_Dest)
    );

    MEM_Stage mem_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PCIDout_regOut),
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