`timescale 1ns / 1ns

module ConditionCheck(
    input [3:0] Cond,
    input [3:0] SR,
    output reg CondOut
    );
    wire Z, C, N, V;
    assign {Z, C, N, V} = SR;
    always @(Cond, SR) begin
        CondOut = 1'b0;
        case(Cond)
            4'd0: CondOut = Z;
            4'd1: CondOut = ~Z;
            4'd2: CondOut = C;
            4'd3: CondOut = ~C;
            4'd4: CondOut = N;
            4'd5: CondOut = ~N;
            4'd6: CondOut = V;
            4'd7: CondOut = ~V;
            4'd8: CondOut = C & (~Z);
            4'd9: CondOut = (~C) & Z;
            4'd10: CondOut = N == V;
            4'd11: CondOut = N != V;
            4'd12: CondOut = (Z == 0) & (N == V);
            4'd13: CondOut = (Z == 1) & (N != V);
            4'd14: CondOut = 1'b1;
            4'd15: CondOut = 1'b1;
            default: CondOut = 1'b0;
        endcase
    end
    
endmodule
