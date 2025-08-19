`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/24/2025 01:24:27 PM
// Design Name: 
// Module Name: ImmGen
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

`timescale 1ns / 1ps

module ImmGen(
    input [31:0] InstCode,   // 32-bit instruction
    output reg [31:0] ImmOut // Sign-extended immediate
);

always @(*) begin
    case (InstCode[6:0])  
        7'b0000011,        
        7'b0010011:       
            ImmOut = {{20{InstCode[31]}}, InstCode[31:20]}; 

        7'b0100011:       
            ImmOut = {{20{InstCode[31]}}, InstCode[31:25], InstCode[11:7]};  

        default: 
            ImmOut = 32'b0;
    endcase
end

endmodule