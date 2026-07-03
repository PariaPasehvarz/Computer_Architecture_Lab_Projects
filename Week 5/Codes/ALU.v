`timescale 1ns / 1ns
module ALU (
    input  [31:0] val1,          
    input  [31:0] val2,          
    input  [3:0]  EXE_CMD,       
    input         C_in,          
    output reg [31:0] ALU_Res,   
    output [3:0]  Status_Bits    
);

    reg carry_out;
    reg overflow;
    wire negative;
    wire zero;

    always @(*) begin
        ALU_Res = 32'd0;
        carry_out = 1'b0;
        overflow = 1'b0;

        case (EXE_CMD)
            4'b0001: ALU_Res = val2;                         
            4'b1001: ALU_Res = ~val2;                       
            4'b0010: {carry_out, ALU_Res} = val1 + val2;    
            4'b0011: {carry_out, ALU_Res} = val1 + val2 + C_in; 
            4'b0100: begin
                ALU_Res   = val1 - val2;
                carry_out = (val1 >= val2);
            end
            4'b0101: begin
                ALU_Res   =
                    val1 - val2 - (1'b1-C_in);

                carry_out =
                    (val1 >= (val2 + (1'b1-C_in)));
            end
            4'b0110: ALU_Res = val1 & val2;                 
            4'b0111: ALU_Res = val1 | val2;                  
            4'b1000:    ALU_Res = val1 ^ val2;                
            default: ALU_Res = 32'd0;
        endcase

        if (EXE_CMD == 4'b0010 || EXE_CMD == 4'b0011) begin 
            overflow = (val1[31] == val2[31]) && (ALU_Res[31] != val1[31]);
        end else if (EXE_CMD == 4'b0100 || EXE_CMD == 4'b0101) begin 
            overflow = (val1[31] != val2[31]) && (ALU_Res[31] != val1[31]);
        end else begin
            overflow = 1'b0;
        end
    end

    assign negative = ALU_Res[31];
    assign zero = (ALU_Res == 32'd0);

    assign Status_Bits = {zero, carry_out, negative, overflow};

endmodule