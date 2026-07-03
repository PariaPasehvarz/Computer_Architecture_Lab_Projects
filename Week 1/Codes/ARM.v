module ARM (
    input clk, rst
);
    wire freeze = 1'b0;   
    wire flush = 1'b0;         
    wire Branch_taken = 1'b0;
    wire [31:0] BranchAddr = 32'b0;

    wire [31:0] PC_if, Instruction_if;     
    wire [31:0] PC_id, Instruction_id;     
    
    wire [31:0] PC_id_out;    
    wire [31:0] PC_ex, PC_ex_out;
    wire [31:0] PC_mem, PC_mem_out;   
    wire [31:0] PC_wb, PC_wb_out;   
    wire [31:0] PC_final;            

    IF_Stage if_stage (
        .clk(clk), .rst(rst),
        .freeze(freeze), .Branch_taken(Branch_taken),
        .BranchAddr(BranchAddr),
        .PC(PC_if),
        .Instruction(Instruction_if)
    );

    IF_Stage_Reg if_id_reg (
        .clk(clk), .rst(rst),
        .freeze(freeze), .flush(flush),
        .PC_in(PC_if),
        .Instruction_in(Instruction_if),
        .PC(PC_id),
        .Instruction(Instruction_id)
    );

    ID_Stage id_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_id),
        .PC(PC_id_out) 
    );

    ID_Stage_Reg id_ex_reg (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_id_out),
        .PC(PC_ex)
    );

    EXE_Stage ex_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_ex),
        .PC(PC_ex_out) 
    );

    EXE_Stage_Reg ex_mem_reg (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_ex_out),
        .PC(PC_mem)
    );

    MEM_Stage mem_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_mem),
        .PC(PC_mem_out) 
    );

    MEM_Stage_Reg mem_wb_reg (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_mem_out),
        .PC(PC_wb)
    );

    WB_Stage wb_stage (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_wb),
        .PC(PC_wb_out) 
    );

    WB_Stage_Reg wb_reg (
        .clk(clk),
        .rst(rst),
        .PC_in(PC_wb_out),
        .PC(PC_final)
    );

endmodule