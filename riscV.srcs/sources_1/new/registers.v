`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/03/2025 02:31:30 PM
// Design Name: 
// Module Name: registers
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


module registers (
    input clk,reg_write,
    input [4:0] read_reg1, read_reg2, write_reg,
    input [31:0] write_data,
    output [31:0] read_data1, read_data2
);

    reg [31:0] register_file[0:31];

    always @(posedge clk) begin
        if (reg_write && (write_reg != 0)) begin
            register_file[write_reg] <= write_data;
        end
    end

    //if read reg1 == 0 then read data1 = 0 else read data1 = register_file[read_reg1]
    assign read_data1 = (read_reg1 == 0) ? 0 : register_file[read_reg1];
    assign read_data2 = (read_reg2 == 0) ? 0 : register_file[read_reg2];
    
    integer i;
    initial begin
        // initializeaza fiecare reg cu val adresei sale
        for (i = 0; i < 32; i = i + 1) begin
            register_file[i] = i;
        end
        register_file[0] <= 0;
    end

endmodule
