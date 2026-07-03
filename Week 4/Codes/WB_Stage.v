`timescale 1ns / 1ns

module WB_Stage(
    input WB_EN,
    input MEM_R_EN,
    input [31:0] ALU_Res,
    input [31:0] Mem_data,
    input [3:0] Dest,
    output writebackEN,
    output [31:0] result_WB,
    output [3:0] WB_Dest
    );
    
    assign writebackEN = WB_EN;
    assign result_WB = MEM_R_EN ? Mem_data : ALU_Res;
    assign WB_Dest = Dest;
endmodule
