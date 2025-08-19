`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/24/2025 12:55:15 PM
// Design Name: 
// Module Name: DataMem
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


module DataMem(
    input clk,          
    input MemRead,
    input MemWrite,
    input [8:0] addr,
    input [31:0] write_data,
    output reg [31:0] read_data
);
    reg [31:0] memory [0:127];
    
    always @(*) begin
        if (MemRead) read_data = memory[addr[8:2]];
        else read_data = 32'b0;
    end
    
    always @(posedge clk) begin
        if (MemWrite) memory[addr[8:2]] <= write_data;
    end
endmodule