`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/24/2025 12:22:13 PM
// Design Name: 
// Module Name: Mux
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


module mux21(
    input S,             
    input [31:0] D1,     
    input [31:0] D2,     
    output reg [31:0] Y  
);
always @(*) begin
    case(S)
        1'b0: Y = D1;
        1'b1: Y = D2;
        default: Y = 32'b0;
    endcase
end
endmodule
