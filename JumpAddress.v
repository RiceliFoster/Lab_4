`timescale 1ns / 1ps

// Uses concatenation to consstruct address versus BranchTarget which uses addition to calculate address


module JumpAddress( // Tells processor to jump back to the instruction labeled loop or whatever
    input [31:0] PCPlus4,
    input [25:0] JumpImmediate,
    
    output [31:0] JumpTarget

);
// 4 + 26 + 2 = 32 total bits
// first four preserve highest four bits of PCPlus4
// middle come directly from jump instruction
// Last two bits are always 00 for J instructions

    assign JumpTarget = {PCPlus4[31:28], JumpImmediate[25:0], 2'b00};



endmodule
