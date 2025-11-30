`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/10/2025 02:39:58 PM
// Design Name: 
// Module Name: RISC_V_IF_ID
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


module RISC_V_IF_ID(input clk,
                    input reset,
                    input IF_ID_write,
                    input PCSrc,
                    input PC_write,
                    input [31:0] PC_Branch,
                    input RegWrite_WB,
                    input [31:0] ALU_DATA_WB,
                    input [4:0] RD_WB,
                    output [31:0] PC_ID,
                    output [31:0] INSTRUCTION_ID,
                    output [31:0] IMM_ID,
                    output [31:0] REG_DATA1_ID,
                    output [31:0] REG_DATA2_ID,
                    output [2:0]  FUNCT3_ID,
                    output [6:0]  FUNCT7_ID,
                    output [6:0]  OPCODE_ID,
                    output [4:0]  RD_ID,
                    output [4:0]  RS1_ID,
                    output [4:0]  RS2_ID);

    wire [31:0] PC_IF;
    wire [31:0] INSTRUCTION_IF;
    wire [31:0] PC_plus4;
    wire [31:0] PC_next;

    adder ADD_PC(PC_IF, 32'd4, PC_plus4);

    mux2_1 MUX_PC(PC_plus4, PC_Branch, PCSrc, PC_next);

    PC PC_REG(clk, reset, PC_write, PC_next, PC_IF);

    instruction_memory IMEM(PC_IF[11:2], INSTRUCTION_IF);

    IF_ID PIPE_IF_ID(clk, IF_ID_write, reset, PC_IF, INSTRUCTION_IF, PC_ID, INSTRUCTION_ID);

    ID ID_STAGE(clk, PC_ID, INSTRUCTION_ID, RegWrite_WB, ALU_DATA_WB, RD_WB,
                IMM_ID, REG_DATA1_ID, REG_DATA2_ID, FUNCT3_ID, FUNCT7_ID,
                OPCODE_ID, RD_ID, RS1_ID, RS2_ID);

endmodule

