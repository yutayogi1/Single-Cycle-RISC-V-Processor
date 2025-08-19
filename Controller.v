`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/08/2025 02:41:55 PM
// Design Name: 
// Module Name: Controller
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


module Controller(
    Opcode,
    ALUSrc,MemtoReg, RegWrite, MemRead, MemWrite,
    ALUOp

    );
    
    input [6:0] Opcode;
    output reg ALUSrc;
    output reg MemtoReg;
    output reg RegWrite;
    output reg MemRead;
    output reg MemWrite;
    output reg [1:0] ALUOp;
    
    always @(*) begin
      ALUSrc = 1'b0;
      MemtoReg = 1'b0;
      RegWrite = 1'b0;
      MemRead = 1'b0;
      MemWrite = 1'b0;
      ALUOp = 2'b00;
       case (Opcode)
        // R-type instructions (ADD, SUB, AND, OR, SLT, NOR)
        7'b0110011: begin
            ALUSrc = 1'b0;      // Both operands from register file
            MemtoReg = 1'b0;     // Result comes from ALU
            RegWrite = 1'b1;     // Write to register file
            MemRead = 1'b0;      // No memory read
            MemWrite = 1'b0;     // No memory write
            ALUOp = 2'b10;      // ALU should look at funct3/funct7
        end
        
        // I-type ALU instructions (ADDI, ANDI, ORI, SLTI, NORI)
        7'b0010011: begin
            ALUSrc = 1'b1;      // Second operand is immediate
            MemtoReg = 1'b0;     // Result comes from ALU
            RegWrite = 1'b1;     // Write to register file
            MemRead = 1'b0;      // No memory read
            MemWrite = 1'b0;     // No memory write
            ALUOp = 2'b00;       // ALU should look at funct3 only
        end
        
        // Load instruction (LW)
        7'b0000011: begin
            ALUSrc = 1'b1;      // Second operand is immediate (address offset)
            MemtoReg = 1'b1;     // Result comes from memory
            RegWrite = 1'b1;     // Write to register file
            MemRead = 1'b1;      // Memory read enabled
            MemWrite = 1'b0;     // No memory write
            ALUOp = 2'b01;       // ALU does addition for address calculation
        end
        
        // Store instruction (SW)
        7'b0100011: begin
            ALUSrc = 1'b1;      // Second operand is immediate (address offset)
            MemtoReg = 1'b0;     // Don't care (no writeback)
            RegWrite = 1'b0;     // No register write
            MemRead = 1'b0;      // No memory read
            MemWrite = 1'b1;     // Memory write enabled
            ALUOp = 2'b01;       // ALU does addition for address calculation
        end
        
        default: begin
            ALUSrc = 1'b0;
            MemtoReg = 1'b0;
            RegWrite = 1'b0;
            MemRead = 1'b0;
            MemWrite = 1'b0;
            ALUOp = 2'b00;
        end
    endcase
    end
    
endmodule
