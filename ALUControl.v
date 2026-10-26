`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/19/2026 11:44:54 PM
// Design Name: 
// Module Name: ALUControl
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


// Decides which mathematical or logical operation the ALU should perform
module ALUControl(

    input [5:0] opcode,
    input [5:0] funct,
    input [4:0] rt,
    output reg [4:0] ALUSelect // goes into ALU32Bit

    );
    
    
    
    always @(*) begin
        ALUSelect = 4'b0000; // Default case is add
        
        case (opcode)
        
            6'h00: begin // R-type instructions
                case (funct)
                    6'h20: ALUSelect = 5'd0; // add
                    6'h22: ALUSelect = 5'd1; // sub
                    6'h24: ALUSelect = 5'd3; // and
                    6'h25: ALUSelect = 5'd4; // or
                    6'h27: ALUSelect = 5'd5; // nor
                    6'h26: ALUSelect = 5'd6; // xor
                    6'h00: ALUSelect = 5'd7; // sll
                    6'h02: ALUSelect = 5'd8; // srl
                    6'h2A: ALUSelect = 5'd9; // slt
         
               endcase
               
           end
            
            // I-type instructions
            6'h08: ALUSelect = 5'd0; // addi
            6'h0C: ALUSelect = 5'd3; //andi
            6'h0D: ALUSelect = 5'd4; // ori
            6'h0E: ALUSelect = 5'd6; // xori
            6'h0A: ALUSelect = 5'd9; // slti
            
            // Branch Instructions
            6'h04: ALUSelect = 5'd11; // beq
            6'h05: ALUSelect = 5'd12; // bne
            6'h07: ALUSelect = 5'd14; // bgtz
            6'h06: ALUSelect = 5'd15; // blez
           
           // Mul
            6'h1C: ALUSelect = 5'd2; // mul
            
            // Memory (uses add)
            6'h23: ALUSelect = 5'd0; // lw
            6'h2B: ALUSelect = 5'd0; // sw
            6'h20: ALUSelect = 5'd0; // lb
            6'h21: ALUSelect = 5'd0; // lh
            6'h28: ALUSelect = 5'd0; // sb
            6'h29: ALUSelect = 5'd0; // sh
            
            // Branch with different rt values
            6'h01: begin
                case (rt)
                    5'b00000: ALUSelect = 5'd16; // bltz
                    5'b00001: ALUSelect =  5'd13; // bgez
                 endcase
           
           end
           
            
            
        endcase
   end
            
            
        
endmodule
