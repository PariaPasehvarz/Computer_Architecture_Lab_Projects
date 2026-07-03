`timescale 1ns / 1ns

module RegisterNbit #(parameter n=32)(
    input clk,
    input rst,
    input freeze,
    input flush,
    input [n-1:0] RegIn,
    output reg [n-1:0] RegOut
    );
    
  	always@(posedge clk, posedge rst)begin
		if(rst == 1'b1)
			RegOut <= 0;
		else
			if(freeze == 1'b1)
				RegOut <= RegOut;
			else if (flush == 1'b1)
				RegOut <= 0;
			else
				RegOut <= RegIn;
	end
endmodule
