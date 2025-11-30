`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/24/2025 03:23:46 AM
// Design Name: 
// Module Name: tb_riscv_if_id
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns/1ps

module tb_riscv_if_id();
    reg clk;
    reg reset;
    reg IF_ID_write;
    reg PCSrc;
    reg PC_write;
    reg RegWrite_WB;

    reg  [31:0] PC_Branch;
    reg  [31:0] ALU_DATA_WB;
    reg  [4:0]  RD_WB;

    wire [31:0] PC_ID;
    wire [31:0] INSTRUCTION_ID;
    wire [31:0] IMM_ID;
    wire [31:0] REG_DATA1_ID;
    wire [31:0] REG_DATA2_ID;

    wire [2:0] FUNCT3_ID;
    wire [6:0] FUNCT7_ID, OPCODE_ID;
    wire [4:0] RD_ID, RS1_ID, RS2_ID;

    RISC_V_IF_ID dut (
        .clk(clk),
        .reset(reset),
        .IF_ID_write(IF_ID_write),
        .PCSrc(PCSrc),
        .PC_write(PC_write),
        .PC_Branch(PC_Branch),
        .RegWrite_WB(RegWrite_WB),
        .ALU_DATA_WB(ALU_DATA_WB),
        .RD_WB(RD_WB),
        .PC_ID(PC_ID),
        .INSTRUCTION_ID(INSTRUCTION_ID),
        .IMM_ID(IMM_ID),
        .REG_DATA1_ID(REG_DATA1_ID),
        .REG_DATA2_ID(REG_DATA2_ID),
        .FUNCT3_ID(FUNCT3_ID),
        .FUNCT7_ID(FUNCT7_ID),
        .OPCODE_ID(OPCODE_ID),
        .RD_ID(RD_ID),
        .RS1_ID(RS1_ID),
        .RS2_ID(RS2_ID)
    );
    
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        PC_write = 1;
        IF_ID_write = 1;
        PCSrc = 0;
        PC_Branch = 0;

        RegWrite_WB = 0;
        ALU_DATA_WB = 0;
        RD_WB = 0;

        #20 reset = 0;

        #500 $finish;
    end

endmodule
