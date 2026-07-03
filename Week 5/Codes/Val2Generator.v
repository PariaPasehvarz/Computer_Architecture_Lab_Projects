`timescale 1ns / 1ns
module Val2Generator (
    input  [31:0] val_Rm,         
    input  [11:0] shift_operand,   
    input         I,               
    input         is_LDR_STR,     
    output reg [31:0] Val2
);
    integer i;
    wire [7:0] immed_8     = shift_operand[7:0];
    wire [3:0] rotate_imm  = shift_operand[11:8];
    wire [4:0] rotate_val  = rotate_imm * 2; 
    
    wire [4:0] shift_imm   = shift_operand[11:7];
    wire [1:0] shift_type  = shift_operand[6:5];

    always @(*) begin
        if (is_LDR_STR) begin
            Val2 = {{20{shift_operand[11]}}, shift_operand};
        end
        else if (I) begin
            Val2 = {24'b0, immed_8};
            Val2 = (Val2 >> rotate_val) | (Val2 << (32 - rotate_val));
        end
        else begin
            case (shift_type)
                2'b00: Val2 = val_Rm <<  shift_imm;                 
                2'b01: Val2 = val_Rm >>  shift_imm;                 
                2'b10: Val2 = $signed(val_Rm) >>> shift_imm;       
                2'b11: begin                                  // ROR
                        Val2 = val_Rm;
                        for (i = 0; i < shift_imm; i = i + 1) begin
                            Val2 = {Val2[0], Val2[31:1]};
                        end
                    end
                default: Val2 = 32'd0;
            endcase
        end
    end

endmodule