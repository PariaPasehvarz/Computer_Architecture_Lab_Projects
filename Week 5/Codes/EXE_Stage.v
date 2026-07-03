`timescale 1ns / 1ns

module Exe_Stage (
    input clk, 
    input rst, 

    input [31:0] ID_EXE_PC,
    input [31:0] ID_EXE_Val_Rn, 
    input [31:0] ID_EXE_Val_Rm, 
    input [11:0] ID_EXE_Shift_op,  
    input [23:0] ID_EXE_Sign_imm24,
    input [3:0]  ID_EXE_EXE_CMD,
    input [3:0]  ID_EXE_Dest_Reg,
    input        ID_EXE_I_bit, 
    input        ID_EXE_S_bit,       
    input        ID_EXE_B_bit,      
    input        ID_EXE_MEM_R_EN, 
    input        ID_EXE_MEM_W_EN, 
    input        ID_EXE_WB_EN, 

    output [31:0] EXE_MEM_ALU_Res,
    output [31:0] EXE_MEM_Val_Rm,
    output [3:0]  EXE_MEM_Dest_Reg,
    output        EXE_MEM_MEM_R_EN,
    output        EXE_MEM_MEM_W_EN, 
    output        EXE_MEM_WB_EN, 

    output [31:0] Branch_Addr,
    output [3:0]  Current_Status, 
    output Branch_Tacken   
);

    reg [3:0] SR; 
    
    wire [31:0] Val2_Out;
    wire [3:0]  ALU_Status; 

    assign Branch_Addr = ID_EXE_PC + 32'd1 + {{8{ID_EXE_Sign_imm24[23]}}, ID_EXE_Sign_imm24};

    Val2Generator val2_gen (
        .val_Rm(ID_EXE_Val_Rm), 
        .shift_operand(ID_EXE_Shift_op),
        .I(ID_EXE_I_bit),
        .is_LDR_STR(ID_EXE_MEM_R_EN | ID_EXE_MEM_W_EN),
        .Val2(Val2_Out)
    );

    ALU alu_inst (
        .val1(ID_EXE_Val_Rn),
        .val2(Val2_Out),
        .EXE_CMD(ID_EXE_EXE_CMD),
        .C_in(SR[2]), 
        .ALU_Res(EXE_MEM_ALU_Res),
        .Status_Bits(ALU_Status)
    );

    always @(negedge clk or posedge rst) begin
        if (rst) 
            SR <= 4'b0000;
        else if (ID_EXE_S_bit) 
            SR <= ALU_Status;
        else 
            SR <= SR;
    end

    assign Current_Status = SR;

    assign EXE_MEM_Val_Rm  = ID_EXE_Val_Rm;
    assign EXE_MEM_Dest_Reg = ID_EXE_Dest_Reg;
    assign EXE_MEM_MEM_R_EN = ID_EXE_MEM_R_EN;
    assign EXE_MEM_MEM_W_EN = ID_EXE_MEM_W_EN;
    assign EXE_MEM_WB_EN    = ID_EXE_WB_EN;
    assign Branch_Tacken = ID_EXE_B_bit;

endmodule