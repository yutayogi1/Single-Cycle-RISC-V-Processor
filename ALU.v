`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/24/2025 12:51:06 PM
// Design Name: 
// Module Name: ALU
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

module ALU(
    input [31:0] A_in, B_in,     // ALU 32-bit inputs
    input [3:0] ALU_Sel,         // ALU 4-bit operation select
    output [31:0] ALU_Out,       // ALU 32-bit output
    output reg Carry_Out,        // Carry flag
    output Zero,                 // Zero flag (1 if result is 0)
    output reg Overflow = 1'b0   // Overflow flag (initialized to 0)
);

    reg [31:0] ALU_Result;
    reg [32:0] temp;            // Temporary for carry calculation
    reg [32:0] twos_com;        // For 2's complement in subtraction

    assign ALU_Out = ALU_Result; // ALU output
    assign Zero = (ALU_Result == 0); // Zero flag

    always @(*) begin
        Overflow = 1'b0;
        Carry_Out = 1'b0;
        
        case(ALU_Sel)
            4'b0000: // Bitwise AND
                ALU_Result = A_in & B_in;

            4'b0001: // Bitwise OR
                ALU_Result = A_in | B_in;

            4'b0010: // Signed Addition (with Overflow/Carry)
                begin
                    ALU_Result = $signed(A_in) + $signed(B_in);
                    temp = {1'b0, A_in} + {1'b0, B_in};
                    Carry_Out = temp[32];
                    if ((A_in[31] & B_in[31] & ~ALU_Result[31]) | 
                        (~A_in[31] & ~B_in[31] & ALU_Result[31]))
                        Overflow = 1'b1;
                end

            4'b0110: // Signed Subtraction (with Overflow)
                begin
                    ALU_Result = $signed(A_in) - $signed(B_in);
                    twos_com = ~(B_in) + 1'b1;
                    if ((A_in[31] & twos_com[31] & ~ALU_Result[31]) | 
                        (~A_in[31] & ~twos_com[31] & ALU_Result[31]))
                        Overflow = 1'b1;
                end

            4'b0111: // Signed Less Than (SLT)
                ALU_Result = ($signed(A_in) < $signed(B_in)) ? 32'd1 : 32'd0;

            4'b1100: // Bitwise NOR
                ALU_Result = ~(A_in | B_in);

            4'b1111: // Equality Check
                ALU_Result = (A_in == B_in) ? 32'd1 : 32'd0;

            default: // Default to addition
                ALU_Result = A_in + B_in;
        endcase
    end
endmodule