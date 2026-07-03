`timescale 1ns / 1ns


module IF_Stage_TB();
    reg clk = 1'b0, rst = 1'b1;
    ARM UUT(.clk(clk), .rst(rst));
    
    always #10 clk = ~clk;
    initial begin
        #200 rst = 0;
        #400 rst = 1;
        #600 rst = 0;
        #2000 $stop;

    end
endmodule
