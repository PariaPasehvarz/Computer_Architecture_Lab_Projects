module Multiplexer (
    input [31:0] A,     
    input [31:0] B,     
    input sel,         
    output [31:0] Y
);
    assign Y = sel ? B : A;
endmodule