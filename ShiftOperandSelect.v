`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/26/2026 11:23:02 PM
// Design Name: 
// Module Name: ShiftOperandSelect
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


module ShiftOperandSelect(
    input [31:0] ReadData1,
    input [31:0] ReadData2,
    input [31:0] ExtendedImmediate,
    input [4:0] Shamt,
    input ALUSrc,
    input ShiftSelect,
    
    output reg [31:0] ALU_A,
    output reg [31:0] ALU_B
    );
    
    always @(*) begin
        if (ShiftSelect) begin // If shift select is 1, ALU input A comes from ReadData 2 
            ALU_A = ReadData2;
        end
        
        else begin
            ALU_A = ReadData1; // If shift select is 0, ALU input A comes from ReadData1+
        end
    
        if (ShiftSelect) begin // If shift select is 1, ALU input B is shamt field (shift amount)
            ALU_B = {27'b0, Shamt};
         end
        
        else if (ALUSrc) begin // If ALU SRC is 1 instead, ALU input B is extended immediate
            ALU_B = ExtendedImmediate;
        end
        
        else begin // Else, ALU_B input comes from ReadData2 per usual
            ALU_B = ReadData2;
        end
    end

  
    
    
endmodule
