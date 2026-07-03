`timescale 1ns / 1ns

module MEM_Stage(
    input clk,
    input rst,
    input WB_EN,
    input MEM_R_EN,
    input MEM_W_EN,
    input [31:0] ALU_Res,
    input [31:0] Val_Rm,
    input [3:0] Dest,

    output WB_ENout,
    output MEM_R_ENout,
    output [31:0] ALU_Resout,
    output [31:0] Mem_data,
    output [3:0] Destout
    );
    assign WB_ENout = WB_EN;
    assign MEM_R_ENout = MEM_R_EN;
    assign ALU_Resout = ALU_Res;
    DataMemory mem(
        .clk(clk),
        .rst(rst),
        .memAdr(ALU_Res),
        .writeData(Val_Rm),
        .memRead(MEM_R_EN),
        .memWrite(MEM_W_EN),
        .readData(Mem_data)
    );
    
    
    assign Destout = Dest;
endmodule
