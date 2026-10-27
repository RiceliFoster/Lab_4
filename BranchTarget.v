`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2026 11:25:59 PM
// Design Name: 
// Module Name: BranchTarget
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

// Calulates TargetAddress
module BranchTarget(
    input [31:0] PCPlus4,
    input [31:0] SignExtendedImmediate,
    
    output [31:0] BranchAddress
    );
    
    // Example
        // PCPlus4 = 32'd104
        // SignExtendedImmediate = 32'd3
        // BranchAddress = 104 + (3 << 2)
        // == 104 + 12 = 116
    
    assign BranchAddress = (SignExtendedImmediate << 2) + PCPlus4; 
    
endmodule
