`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/25/2026 04:43:43 PM
// Design Name: 
// Module Name: ZeroExtend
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



module ZeroExtend(
input [15:0] Instruction, 
output [31:0] ZeroExtendOut);

assign ZeroExtendOut = {16'b0, Instruction [15:0]}; // Pad with 0's for use in logical immediate comparisons (two's complement
// from SignExtension won't work) 
    
    
endmodule