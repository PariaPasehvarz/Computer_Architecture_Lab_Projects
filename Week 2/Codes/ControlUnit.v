`timescale 1ns / 1ns

module ControlUnit(
    input S,
    input [3:0] OPCode,
    input [1:0] Mode,
    output [8:0] ContOut
    );
    parameter [3:0] NOP = 4'b0000, MOV = 4'b1101, MVN=4'b1111, ADD=4'b0100, ADC=4'b0101, SUB=4'b0010,
        SBC=4'b0110,AND=4'b0000, ORR=4'b1100,EOR=4'b0001,CMP=4'b1010,TST=4'b1000,LDR=4'b0100,STR=4'b0100;
    parameter BOPCODE=1'b0;
    reg WB_EN, MEM_R_EN, MEM_W_EN, Sout;
    reg[3:0] EXE_CMD;
    reg [8:0] ContOutTemp;

    always @(OPCode, Mode, S) begin
        ContOutTemp = 9'd0;
        {MEM_R_EN, MEM_W_EN} = 2'b00;
        EXE_CMD=4'b0000;
        Sout=1'b0;
        WB_EN=1'b0;
        case({OPCode, Mode})
            {MOV, 2'b00}: begin EXE_CMD=4'b0001; Sout=S; WB_EN=1'b1;end
            {MVN, 2'b00}: begin EXE_CMD=4'b1001; Sout=S; WB_EN=1'b1; end
            {ADD, 2'b00}: begin EXE_CMD=4'b0010; Sout=S; WB_EN=1'b1; end
            {ADC, 2'b00}: begin EXE_CMD=4'b0011; Sout=S; WB_EN=1'b1; end
            {SUB, 2'b00}: begin EXE_CMD=4'b0100; Sout=S; WB_EN=1'b1; end
            {SBC, 2'b00}: begin EXE_CMD=4'b0101; Sout=S; WB_EN=1'b1; end
            {AND, 2'b00}: begin EXE_CMD=4'b0110; Sout=S; WB_EN=1'b1; end
            {ORR, 2'b00}: begin EXE_CMD=4'b0111; Sout=S; WB_EN=1'b1; end
            {EOR, 2'b00}: begin EXE_CMD=4'b1000; Sout=S; WB_EN=1'b1; end
            {CMP, 2'b00}: begin EXE_CMD=4'b0100; Sout=1'b1; WB_EN=1'b0; end
            {TST, 2'b00}: begin EXE_CMD=4'b0110; Sout=1'b1; WB_EN=1'b0; end
            {LDR, 2'b01}: begin 
                if (S)begin
                    EXE_CMD=4'b0010; Sout=1'b1; WB_EN=1'b1; MEM_R_EN=1'b1;
                end
                else begin
                    EXE_CMD=4'b0010; Sout=1'b0; WB_EN=1'b0; MEM_W_EN=1'b1;
                end
            end
            default: begin ContOutTemp = 9'd0; {MEM_R_EN, MEM_W_EN} = 2'b00; end
        endcase
    end    
    assign ContOut = (OPCode[3]==BOPCODE && Mode==2'b10) ? {9'b010000000} : {Sout, 1'b0, EXE_CMD, MEM_W_EN, MEM_R_EN, WB_EN};
endmodule
