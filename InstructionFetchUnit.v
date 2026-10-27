`timescale 1ns / 1ps

// NEED: RESET CONDITIONS?
// registers are generally clocked, even within modules

module InstructionFetchUnit(
    input PCSrc, Rst, Clk,
    input [31:0] JumpAddress,
    output reg [31:0] Instruction,
    output reg [31:0] PCAddResult
    );
    
    // mux connections
    wire [31:0] PCSrcMux_out;
    wire [31:0] PCSrcMux_inA;
    wire [31:0] PCSrcMux_inB;
    
    // PC connections
    wire [31:0] PCResult;
    
    // registers to hold data until clk
    reg [31:0] TempInstruction;
    reg [31:0] TempPCAddResult;
    
    // do inputs and outputs need wire assignments?
    
    Mux32Bit2To1_PCSrc u_Mux32Bit2To1_PCSrc (
        .out(PCSrcMux_out),
        .inA(PCSrcMux_inA),
        .inB(PCSrcMux_inB),
        .sel(PCSrc)
    );
    
    ProgramCounter u_ProgramCounter (
        .Address(PCSrcMux_out),
        .PCResult(PCResult),
        .Reset(Rst),
        .Clk(Clk)
    );
    
    PCAdder u_PCAdder (
        .PCResult(PCResult),
        .PCAddResult(TempPCAddResult)
    );
    
    InstructionMemory u_InstructionMemory (
        .Address(PCResult),
        .Instruction(TempInstruction)
    );
    
    always @ (posedge Clk) begin
        Instruction <= TempInstruction;
        PCAddResult <= TempPCAddResult;
    end
    
endmodule

