`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/08/2025 10:56:34 PM
// Design Name: 
// Module Name: processor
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

module processor (
    input clk,
    input reset,
    output [31:0] Result
);

    // Internal control signals
    wire ALUSrc;
    wire MemtoReg;
    wire RegWrite;
    wire MemRead;
    wire MemWrite;
    wire [1:0] ALUOp;
    wire [3:0] ALU_CC;
    
    // Instruction fields
    wire [6:0] opcode;
    wire [6:0] funct7;
    wire [2:0] funct3;

    // Instantiate the Controller
    Controller controller (
        .Opcode(opcode),
        .ALUSrc(ALUSrc),
        .MemtoReg(MemtoReg),
        .RegWrite(RegWrite),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .ALUOp(ALUOp)
    );

    // Instantiate the ALU Controller
    ALUController alu_controller (
        .ALUOp(ALUOp),
        .Funct7(funct7),
        .Funct3(funct3),
        .Operation(ALU_CC)
    );

    // Instantiate the Datapath
    Datapath #(
        .PC_W(8),
        .INS_W(32),
        .RF_ADDRESS(5),
        .DATA_W(32),
        .DM_ADDRESS(9),
        .ALU_CC_W(4)
    ) datapath (
        .clk(clk),
        .reset(reset),
        .reg_write(RegWrite),
        .mem2reg(MemtoReg),
        .alu_src(ALUSrc),
        .mem_write(MemWrite),
        .mem_read(MemRead),
        .alu_cc(ALU_CC),
        .opcode(opcode),
        .funct7(funct7),
        .funct3(funct3),
        .alu_result(Result)
    );

endmodule
