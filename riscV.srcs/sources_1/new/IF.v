`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/03/2025 02:21:54 PM
// Design Name: 
// Module Name: IF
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


module IF (
    input clk, reset,
    input PCSrc, PC_write,
    input [31:0] PC_Branch,
    output [31:0] PC_IF, INSTRUCTION_IF
);

    wire [31:0] PC_plus_4;   // output sumator
    wire [31:0] PC_mux_in;   // output multiplexor, urm val a PC

    adder pc_adder (PC_IF, 32'd4, PC_plus_4);
    mux2_1 pc_mux (PC_plus_4, PC_Branch, PCSrc, PC_mux_in);
    PC program_counter (clk, reset, PC_write, PC_mux_in, PC_IF);
    instruction_memory instr_mem (PC_IF[11:2], INSTRUCTION_IF);

endmodule
