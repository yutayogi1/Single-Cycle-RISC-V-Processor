`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/08/2025 10:45:30 PM
// Design Name: 
// Module Name: ALUController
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


module ALUController(
    ALUOp, Funct7, Funct3, Operation
    );
    
    input [1:0] ALUOp;
    input [6:0] Funct7;
    input [2:0] Funct3;
    output reg [3:0] Operation;
      
    always @(*) begin
    case (ALUOp)
        // R-type instructions 
        2'b10: begin
            case ({Funct7, Funct3})
                // AND
                {7'b0000000, 3'b111}: Operation = 4'b0000;
                // OR
                {7'b0000000, 3'b110}: Operation = 4'b0001;
                // NOR
                {7'b0000000, 3'b100}: Operation = 4'b1100;
                // SLT
                {7'b0000000, 3'b010}: Operation = 4'b0111;
                // ADD
                {7'b0000000, 3'b000}: Operation = 4'b0010;
                // SUB
                {7'b0100000, 3'b000}: Operation = 4'b0110;
                default: Operation = 4'b0000; // Default to AND
            endcase
        end
        
        // I-type ALU instructions 
        2'b00: begin
            case (Funct3)
                // ANDI
                3'b111: Operation = 4'b0000;
                // ORI
                3'b110: Operation = 4'b0001;
                // NORI
                3'b100: Operation = 4'b1100;
                // SLTI
                3'b010: Operation = 4'b0111;
                // ADDI
                3'b000: Operation = 4'b0010;
                default: Operation = 4'b0010; 
            endcase
        end
        

        2'b01: Operation = 4'b0010;
        
    endcase
end
endmodule
