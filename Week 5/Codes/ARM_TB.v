`timescale 1ns / 1ns


module ARM_TB();
    reg clk = 1'b0, rst = 1'b1, Forwarding_EN = 1'b1;
    ARM UUT(.clk(clk), .rst(rst), .Forwarding_EN(Forwarding_EN));
    
    always #10 clk = ~clk;
    initial begin
        #190 rst = 0;
        #10000 $stop;

    end
endmodule
