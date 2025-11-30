`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/10/2025 02:36:03 PM
// Design Name: 
// Module Name: IF_ID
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


module IF_ID(input clk,
             input IF_ID_Write,
             input reset, 
             input [31:0] PC_IF, INSTRUCTION_IF,
             output reg [31:0] PC_ID, INSTRUCTION_ID);

always @(posedge clk) begin
    if (reset) begin
        PC_ID <= 0;
        INSTRUCTION_ID <= 0;
    end
    else if (IF_ID_Write) begin
        PC_ID <= PC_IF;
        INSTRUCTION_ID <= INSTRUCTION_IF;
    end
end

endmodule

