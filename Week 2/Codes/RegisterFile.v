`timescale 1ns / 1ns


module RegisterFile(
    input clk,
    input rst,
    input [3:0] src_1,
    input [3:0] src_2,
    input [3:0] Dest_WB,
    input [31:0] Result_WB,
    input writeBackEN,
    output [31:0] reg_out_1,
    output [31:0] reg_out_2
    );
    
    reg [31:0] data[0:14];
    integer i, j;
    initial begin
        for (i = 0; i < 15; i = i + 1) begin
            data[i] = i;
        end
    end
    assign reg_out_1 = data[src_1];
    assign reg_out_2 = data[src_2];
    
    always @(negedge clk, posedge rst)begin
        if (rst) begin
            for (j = 0; j < 15; j = j + 1) begin
                    data[j] = j;
            end   
        end
        else if (writeBackEN)
            data[Dest_WB] = Result_WB;
    end
endmodule
