`timescale 1ns / 1ps

// NEED: RESET CONDITIONS?

module InstructionDecodeUnit(
    input Rst, Clk,
    input [31:0] Instruction,
    input [31:0] NextInstruction,
    input [31:0] WriteRegister,
    input [31:0] WriteData,
    output reg [31:0] ReadData1,
    output reg [31:0] ReadData2,
    output reg [15:0] Instruction15To0Extended,
    output reg [4:0] Instruction20To16,
    output reg [4:0] Instruction15To11,
    output reg WB_RegWrite,
    output reg MEM_Branch1,
    output reg MEM_MemWrite,
    output reg MEM_MemRead,
    output reg EX_RegDst,
    output reg ALUOp,
    output reg ALUSrc
    );
    
    // TO-DO: assign these wires to appropriate Instruction fields
    wire ReadRegister1;
    wire ReadRegister2;
    wire Instruction15To0;
    
    RegisterFile u_RegisterFile (
        .ReadRegister1(), 
        .ReadRegister2(), 
        .WriteRegister(WriteRegister),
        .WriteData(),
        .RegWrite(),
        .Clk(),
        .ReadData1(),
        .ReadData2()
    );
    
    SignExtension u_SignExtension (
        .Instruction(), 
        .SignExtendOut()
    );
    
    Controller u_Controller (
        .Instruction(),
        .WB(),
        .M(),
        .EX(),
        .ZeroExtend(),
        .MemSize(),
        .PCSelect(),
        .ShiftSelect(),
        .Link()
    );
    
endmodule

