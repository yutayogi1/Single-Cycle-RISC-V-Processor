`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/24/2025 12:23:14 PM
// Design Name: 
// Module Name: RegFile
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

module RegFile(
    input clk, reset, rg_wrt_en,
    input [4:0] rg_rd_addr1, rg_rd_addr2, rg_wrt_addr,
    input [31:0] rg_wrt_data,
    output [31:0] rg_rd_data1, rg_rd_data2
);

    reg [31:0] regfile [0:31]; // 32 registers x 32-bit
    integer i;


    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i <= 31; i = i + 1)
                regfile[i] <= 32'b0;
        end
        else if (rg_wrt_en) begin
            regfile[rg_wrt_addr] <= rg_wrt_data;
        end
    end


    assign rg_rd_data1 = regfile[rg_rd_addr1];
    assign rg_rd_data2 = regfile[rg_rd_addr2];

endmodule