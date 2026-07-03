module Hazard_Unit(
    input [3:0] MEM_Dest,
    input MEM_WB_EN,
    input [3:0] EXE_Dest,
    input EXE_WB_EN,
    input [3:0] src1,
    input [3:0] src2,
    input Two_Src,
    input Forwarding_EN,    
    input EXE_MEM_MEM_R_EN,  
    output Hazard
    );

    wire Hazard_Detected;
    
    assign Hazard_Detected = ((src1 == EXE_Dest && EXE_WB_EN == 1'b1 ) || 
                              (src2 == EXE_Dest && EXE_WB_EN == 1'b1 && Two_Src == 1'b1) ||  
                              (src1 == MEM_Dest && MEM_WB_EN == 1'b1 ) || 
                              (src2 == MEM_Dest && MEM_WB_EN == 1'b1 && Two_Src == 1'b1));

    assign Hazard = (Forwarding_EN == 1'b0) ? Hazard_Detected : 
                    (Hazard_Detected && EXE_MEM_MEM_R_EN); 

endmodule