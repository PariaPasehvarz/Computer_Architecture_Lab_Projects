`timescale 1ns / 1ns

module ARM (
    input clk, rst,
    input Forwarding_EN
);
    wire freeze;   
    wire Branch_taken;
    wire [31:0] Branch_Addr;

    wire [31:0] IF_PC, IF_Instruction;     
    
    wire [31:0] ID_PC, ID_Instruction;     
    wire [31:0] ID_PC_out, ID_Val_Rn, ID_Val_Rm;    
    wire [23:0] ID_Signed_imm_24;
    wire [11:0] ID_Shift_operand;
    wire [3:0]  ID_Dest, ID_EXE_CMD, ID_src_1, ID_src_2;
    wire        ID_WB_EN, ID_MEM_R_EN, ID_MEM_W_EN, ID_B, ID_S, ID_Two_src, ID_imm;

    wire [31:0] EXE_PC, EXE_Val_Rn, EXE_Val_Rm;
    wire [23:0] EXE_Signed_imm_24;
    wire [11:0] EXE_Shift_operand;
    wire [3:0]  EXE_Dest, EXE_CMD;
    wire        EXE_WB_EN, EXE_MEM_R_EN, EXE_MEM_W_EN, EXE_B, EXE_S, EXE_imm;

    wire [31:0] EXE_ALU_Res, EXE_Val_Rm_For_Mem;
    wire [3:0]  EXE_Dest_Out, EXE_Status;
    wire        EXE_WB_EN_Out, EXE_MEM_R_EN_Out, EXE_MEM_W_EN_Out;

    wire MEM_WB_EN, MEM_MEM_R_EN, MEM_MEM_W_EN;
    wire [31:0] MEM_ALU_Res, MEM_Val_Rm;
    wire [3:0]  MEM_Dest;

    ////
    wire WB_EN_Mout, MEM_R_EN_Mout;
    wire [31:0] ALU_Res_Mout, Mem_data_Mout;
    wire [3:0] Dest_Mout;
    wire WB_EN_WBin, MEM_R_EN_WBin;
    wire [31:0] ALU_Res_WBin, Mem_data_WBin;
    wire [3:0] DestWBin;
    wire writebackEN;
    wire [3:0] WB_Dest;
    wire [31:0] result_WB;
    wire Hazard;
    assign freeze = Hazard;
    assign flush = Branch_taken;

    Hazard_Unit HU(
        .MEM_Dest(MEM_Dest),
        .MEM_WB_EN(MEM_WB_EN),
        .EXE_Dest(EXE_Dest_Out),
        .EXE_WB_EN(EXE_WB_EN_Out),
        .src1(ID_src_1),
        .src2(ID_src_2),
        .Two_Src(ID_Two_src),
        .Forwarding_EN(Forwarding_EN),          
        .EXE_MEM_MEM_R_EN(EXE_MEM_R_EN_Out),
        .Hazard(Hazard)
        );
    ///

    wire [1:0] Sel_Src1, Sel_Src2;
    wire [3:0] EXE_src1, EXE_src2;

    Forwarding_Unit FU(
        .src1(EXE_src1),
        .src2(EXE_src2),
        .EXE_MEM_Dest(MEM_Dest), 
        .MEM_WB_Dest(DestWBin), 
        .EXE_MEM_WB_EN(MEM_WB_EN),
        .MEM_WB_WB_EN(WB_EN_WBin),
        .Sel_Src1(Sel_Src1),
        .Sel_Src2(Sel_Src2)
    );

    reg [31:0] MUX_Rn_out, MUX_Rm_out;

    always @(*) begin
        case (Sel_Src1)
            2'b00: MUX_Rn_out = EXE_Val_Rn;
            2'b01: MUX_Rn_out = MEM_ALU_Res;    
            2'b10: MUX_Rn_out = result_WB;     
            default: MUX_Rn_out = EXE_Val_Rn;
        endcase
        
        case (Sel_Src2)
            2'b00: MUX_Rm_out = EXE_Val_Rm;
            2'b01: MUX_Rm_out = MEM_ALU_Res;    
            2'b10: MUX_Rm_out = result_WB;      
            default: MUX_Rm_out = EXE_Val_Rm;
        endcase
    end

    // 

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
        .WB_Dest(WB_Dest), .Result_WB(result_WB), .writeBackEN(writebackEN), 
        .Hazard(Hazard), .SR(EXE_Status),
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
        .freeze(1'b0), .flush(Branch_taken),
        .PCIDout(ID_PC_out), .WB_EN(ID_WB_EN), .MEM_R_EN(ID_MEM_R_EN),
        .MEM_W_EN(ID_MEM_W_EN), .EXE_CMD(ID_EXE_CMD), .B(ID_B), .S(ID_S),
        .Val_Rn(ID_Val_Rn), .Val_Rm(ID_Val_Rm),
        .Shift_operand(ID_Shift_operand), .imm(ID_imm),
        .Signed_imm_24(ID_Signed_imm_24), .Dest(ID_Dest),
        .src1(ID_src_1), .src2(ID_src_2),

        .src1_regOut(EXE_src1), .src2_regOut(EXE_src2), 
        .PCIDout_regOut(EXE_PC), .WB_EN_regOut(EXE_WB_EN),
        .MEM_R_EN_regOut(EXE_MEM_R_EN), .MEM_W_EN_regOut(EXE_MEM_W_EN),
        .EXE_CMD_regOut(EXE_CMD), .B_regOut(EXE_B), .S_regOut(EXE_S),
        .Val_Rn_regOut(EXE_Val_Rn), .Val_Rm_regOut(EXE_Val_Rm),
        .Shift_operand_regOut(EXE_Shift_operand), .imm_regOut(EXE_imm),
        .Signed_imm_24_regOut(EXE_Signed_imm_24), .Dest_regOut(EXE_Dest)
    );

    Exe_Stage ex_stage (
        .clk(clk), .rst(rst), 
        .ID_EXE_PC(EXE_PC),
        .ID_EXE_Val_Rn(MUX_Rn_out),
        .ID_EXE_Val_Rm(MUX_Rm_out), 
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
        
        .WB_EN(EXE_WB_EN_Out),
        .MEM_R_EN(EXE_MEM_R_EN_Out),
        .MEM_W_EN(EXE_MEM_W_EN_Out),
        .ALU_Res(EXE_ALU_Res),
        .Val_Rm(EXE_Val_Rm_For_Mem),
        .Dest(EXE_Dest_Out),

        .WB_EN_regOut(MEM_WB_EN),
        .MEM_R_EN_regOut(MEM_MEM_R_EN),
        .MEM_W_EN_regOut(MEM_MEM_W_EN),
        .ALU_Res_regOut(MEM_ALU_Res),
        .Val_Rm_regOut(MEM_Val_Rm),
        .Dest_regOut(MEM_Dest)
    );

    
    MEM_Stage MEMS(
        .clk(clk),
        .rst(rst),
        .WB_EN(MEM_WB_EN),
        .MEM_R_EN(MEM_MEM_R_EN),
        .MEM_W_EN(MEM_MEM_W_EN),
        .ALU_Res(MEM_ALU_Res),
        .Val_Rm(MEM_Val_Rm),
        .Dest(MEM_Dest),
        .WB_ENout(WB_EN_Mout),
        .MEM_R_ENout(MEM_R_EN_Mout),
        .ALU_Resout(ALU_Res_Mout),
        .Mem_data(Mem_data_Mout),
        .Destout(Dest_Mout)
    );
    
    MEM_Stage_reg MEMSR(
        .clk(clk),
        .rst(rst),
        .freeze(1'b0),
        .flush(1'b0),
        .WB_EN_regin(WB_EN_Mout),
        .MEM_R_EN_regin(MEM_R_EN_Mout),
        .ALU_Res_regin(ALU_Res_Mout),
        .Mem_data_regin(Mem_data_Mout),
        .Dest_regin(Dest_Mout),

        .WB_EN_regout(WB_EN_WBin),
        .MEM_R_EN_regout(MEM_R_EN_WBin),
        .ALU_Res_regout(ALU_Res_WBin),
        .Mem_data_regout(Mem_data_WBin),
        .Dest_regout(DestWBin)
    );
    
    WB_Stage WBS(
        .WB_EN(WB_EN_WBin),
        .MEM_R_EN(MEM_R_EN_WBin),
        .ALU_Res(ALU_Res_WBin),
        .Mem_data(Mem_data_WBin),
        .Dest(DestWBin),

        .writebackEN(writebackEN),
        .result_WB(result_WB),
        .WB_Dest(WB_Dest)
    );

endmodule