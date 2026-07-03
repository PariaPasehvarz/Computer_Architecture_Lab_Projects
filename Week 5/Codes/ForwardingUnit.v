module Forwarding_Unit (
    input [3:0] src1,
    input [3:0] src2,
    input [3:0] EXE_MEM_Dest,
    input [3:0] MEM_WB_Dest,
    input EXE_MEM_WB_EN,
    input MEM_WB_WB_EN,
    output reg [1:0] Sel_Src1,
    output reg [1:0] Sel_Src2
);

    always @(*) begin

    // src1
    if (EXE_MEM_WB_EN &&
        (EXE_MEM_Dest != 4'b1111) &&
        (EXE_MEM_Dest == src1))
        Sel_Src1 = 2'b01;

    else if (MEM_WB_WB_EN &&
             (MEM_WB_Dest != 4'b1111) &&
             (MEM_WB_Dest == src1))
        Sel_Src1 = 2'b10;

    else
        Sel_Src1 = 2'b00;

    // src2
    if (EXE_MEM_WB_EN &&
        (EXE_MEM_Dest != 4'b1111) &&
        (EXE_MEM_Dest == src2))
        Sel_Src2 = 2'b01;

    else if (MEM_WB_WB_EN &&
             (MEM_WB_Dest != 4'b1111) &&
             (MEM_WB_Dest == src2))
        Sel_Src2 = 2'b10;

    else
        Sel_Src2 = 2'b00;
end
endmodule