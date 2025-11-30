`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/03/2025 02:43:33 PM
// Design Name: 
// Module Name: imm_gen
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


module imm_gen(
    input  [31:0] in,
    output reg [31:0] out
);

    wire [6:0] opcode = in[6:0];
    wire [2:0] funct3 = in[14:12];

    always @(*) begin
        case (opcode)
            // I-TYPE (addi, lw, jalr, andi, ori, xori, slti, sltiu)
            7'b0010011,     // addi & logical immediates
            7'b0000011,     // lw
            7'b1100111: begin // jalr
                // shift-type (slli, srli, srai)
                if (opcode == 7'b0010011 && 
                   (funct3 == 3'b001 || funct3 == 3'b101)) begin
                    // shamt (zero-extended)
                    out = {27'b0, in[24:20]};
                end else begin
                    // imediat standard I-type (sign-extended)
                    out = {{20{in[31]}}, in[31:20]};
                end
            end

            // S-TYPE: sw (imm = { [31:25] , [11:7] })
            7'b0100011: begin
                out = {{20{in[31]}}, in[31:25], in[11:7]};
            end

            // B-TYPE: beq, bne, blt, bge (imm = [31|7|30:25|11:8|0])
            7'b1100011: begin
                out = {{19{in[31]}}, in[31], in[7], in[30:25], in[11:8], 1'b0};
            end

            // U-TYPE: lui, auipc (imm = [31:12] << 12)
            7'b0110111,     // LUI
            7'b0010111: begin // AUIPC
                out = {in[31:12], 12'b0};
            end

            // J-TYPE: jal (imm = [31|19:12|20|30:21|0])
            7'b1101111: begin
                out = {{11{in[31]}}, in[31], in[19:12], in[20], in[30:21], 1'b0};
            end
            // default
            default: begin
                out = 32'b0;
            end
        endcase
    end

endmodule
