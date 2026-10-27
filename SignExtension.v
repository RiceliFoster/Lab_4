`timescale 1ns / 1ps


module SignExtension(
input [15:0] Instruction, 
output [31:0] SignExtendOut);

    assign SignExtendOut = {{16{Instruction[15]}}, Instruction}; // Turns into two's complement for comparison (for addi, etc)
    
    
endmodule
