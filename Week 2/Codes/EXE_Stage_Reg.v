`timescale 1ns / 1ns

module EXE_Stage_Reg (
    input clk,
    input rst,
    input [31:0] PC_in,
    output reg [31:0] PC
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            PC <= 32'h0000_0000;  
        else
            PC <= PC_in;        
    end
endmodule