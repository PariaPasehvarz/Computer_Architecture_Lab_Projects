`timescale 1ns / 1ns


module Hazard_Unit(
    input [3:0] MEM_Dest,
    input MEM_WB_EN,
    input [3:0] EXE_Dest,
    input EXE_WB_EN,
    input [3:0] src1,
    input [3:0] src2,
    input Two_Src,
    output Hazard
    );
    
    assign Hazard = ((src1 == EXE_Dest && EXE_WB_EN == 1'b1) || 
        (src2 == EXE_Dest && EXE_WB_EN == 1'b1 && Two_Src == 1'b1) ||  
        (src1 == MEM_Dest && MEM_WB_EN == 1'b1) || 
        (src2 == MEM_Dest && MEM_WB_EN == 1'b1 && Two_Src == 1'b1)) ? 1'b1 : 1'b0;
endmodule
