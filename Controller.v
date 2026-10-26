`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/19/2026 08:28:04 PM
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

/*
Arithmetic: 
add: Opcode 0x00 Func  0x20 [R]
addi: Opcode 0x08 Func NA [L]
sub: Opcode 0x00 Fun 0x22 [R]
mul: Opcode 0x00 Func 0 x 18 [R]

Data: 
lw: Opcode 0x23 Func NA [L]
sw: Opcode 0x2B Func NA [L]
sb: Opcode 0x28 Func NA [L]
lh: Opcode 
lb: Opcode 0x20 Func NA [L]
sh: Opcode 0x29 Func NA [L]

Branch:
bgez: Opcode 0x33 Func NA [L]
beq: Opcode 0x04 Func NA [L]
bne: Opcode 0x05 Func NA [L]
bgtz: Opcode 0x07 Func NA [L]
blez: Opcode 0x06 Func NA [L]
bltz: Opcode 0x01 Func NA [L]
j: Opcode 0x02 Func NA [J]
jr: Opcode 0x00 Func 0x08 [R]
jal: Opcode 0x03 Func 0x03 [J]

Instruction:
and: Opcode 0x00 Func 0x24 [R]
andi: Opcode 0x08 Func NA [L]
or: Opcode 0x00 Func 0x25 [R]
nor: Opcode 0x00 Func 0x27 [R]
xor: Opcode 0x00 Func 0x26 [R]
ori: Opcode 0x0D Func NA [L]
xori: Opcode 0x0E Func NA [L]
sll: Opcode 0x00 Func 0x00 [R]
srl: Opcode 0x00 Func 0x02 [R]
slt: Opcode 0x00 Func 0x2A [R]
slti: Opcode 0x0A Func NA [L] 


Wb: RegWrite, MemToReg
M: Branch, MemRead, MemWrite
EX: RegDst, ALUSrc
*/

// Modification recommendations 
    // andi needs zero-extension module (immediate field is 16 bits but ALU operates on 32 bit values) 
        // andi sign extends immediate but andi zero-extends it
        // needs a ZeroExtend signal and a ZeroExtend module?
        
   // sll needs shift amount 
        // our current ALU shifts input A by the lower five bits of B
        // A needs value of $t1 and B = 3.
        // Normal ALU connections do not select operands for sll. Need additional selection logic to route rt and shamt correctly
        
   // lb, lh, lw need different memory sizes
        // All three use "add" but lb reads 8 bits, lh reads 16 and lw reads 32 bits
        // Add 2-bit memsize signal to tell data memory how much data to access
        
   // j, jr, jal needs jump control
        // Since normally PC goes to PC + 4
            // j chooses an instruction-encoded jump targe
            // jr chooses an address from reg
            // jal chooses jump target and saves a return address in $ra
       // Need a way to choose the next PC. Perhaps PCSelect can control a mux to select where PC goes
       
       
 // Necessary modules
    // ZeroExtend for logical immediate instructions
    // MemSize for byte halfword and word access
    // PCSelect and Link for jumps
       
// Decides which part of the datapath to use
module Controller(
input [31:0] Instruction,
output reg [1:0] WB,
output reg [2:0] M,
output reg [1:0] EX,
output reg ZeroExtend, // Choose zero-extension or sign-extension
output reg [2:0] MemSize, // Choose byte, halfword, or word {byte, halfword, word}
output reg [1:0] PCSelect, // Choose where next PC comes from
output reg ShiftSelect, // Select operands needed for shifts
output reg Link // Writing for return address jal
);

wire [5:0] opcode;
wire[5:0] funct;
wire[4:0] rt; 
assign opcode = Instruction[31:26];
assign funct = Instruction[5:0];
assign rt = Instruction[20:16];

// Don't cares are signfied as 0's

// PCSelect encoding 
    // 00 normal PC 
    // 01 instruction jump target
    // 10 register rs for jr
    // 11 ?

always @(*) begin

    WB = 2'b00;
    M = 3'b000;
    EX = 2'b00;
    
    ZeroExtend = 1'b0;
    MemSize = 3'b001; // Word is default
    PCSelect = 2'b00;
    ShiftSelect = 1'b0;
    Link = 1'b0;
    
   
       
    
    case (opcode)
        6'h0: begin // For R-type instructions 
            if (funct == 6'h08) begin // jr
               WB = 2'b00;
               M = 3'b000;
               EX = 2'b00; // needs additional signal to select register rs as next PC
               PCSelect = 2'b10;
            end
            
            else if (funct == 6'h00 || funct == 6'h02) begin // If function == 00 or == 02 (hex) shift select = 1 (for sll and srl)
                WB = 2'b10;
                M = 3'b000;
                EX = 2'b10;
                ShiftSelect = 1'b1;
            end
            
            else begin
                WB = 2'b10;
                M = 3'b000;
                EX = 2'b10; 
            end
       end
       
       6'h08: begin // addi
           WB = 2'b10;
           M = 3'b000;
           EX = 2'b01; 
       end
       
       6'h0C: begin  // andi
            WB = 2'b10;
            M = 3'b000;
            EX = 2'b01;
            ZeroExtend = 1'b1;
       end
       
       6'h0D: begin // ori
           WB = 2'b10;
           M = 3'b000;
           EX = 2'b01; 
           ZeroExtend = 1'b1;
       end
       
       6'h0E: begin // xori
           WB = 2'b10;
           M = 3'b000;
           EX = 2'b01; 
           ZeroExtend = 1'b1;
       end
       
       6'h0A: begin // slti
           WB = 2'b10;
           M = 3'b000;
           EX = 2'b01; 
       end
       
        6'h23: begin // lw
           WB = 2'b11;
           M = 3'b010;
           EX = 2'b01;
           MemSize = 3'b001;
       end  
       
       6'h20: begin // lb 
           WB = 2'b11;
           M = 3'b010;
           EX = 2'b01;
           MemSize = 3'b100;
       end  
        
       6'h21: begin // lh
           WB = 2'b11;
           M = 3'b010;
           EX = 2'b01;
           MemSize = 3'b010;
       end  
       
        6'h2B: begin // sw
           WB = 2'b00;
           M = 3'b001;
           EX = 2'b01;
           MemSize = 3'b001;
       end
       
        6'h28: begin // sb 
           WB = 2'b00;
           M = 3'b001;
           EX = 2'b01;
           MemSize = 3'b100;
       end
       
       6'h29: begin // sh
           WB = 2'b00;
           M = 3'b001;
           EX = 2'b01;
           MemSize = 3'b010;
       end
       
       
       // branch
       6'h01: begin 
       
            case (rt)
                5'b00000: begin // bltz
                    WB = 2'b00;
                    M = 3'b100;
                    EX = 2'b00;
            end
            
                5'b00001: begin // bgez
                    WB = 2'b00;
                    M = 3'b100;
                    EX = 2'b00;
            end
            
            endcase
         
           
       end
       
       6'h04: begin // beq
            WB = 2'b00;
            M = 3'b100;
            EX = 2'b00;
       end
       
       6'h05: begin // bne
            WB = 2'b00;
            M = 3'b100;
            EX = 2'b00;
       end
            
       6'h07: begin // bgtz
            WB = 2'b00;
            M = 3'b100;
            EX = 2'b00;
       end  
       
       6'h06: begin // blez
            WB = 2'b00;
            M = 3'b100;
            EX = 2'b00;
       end
    
       
       6'h02: begin // j
            WB = 2'b00;
            M = 3'b000;
            EX = 2'b00;
            PCSelect = 2'b01;
       end
           
        6'h03: begin // jal [ALSO NEEDS WRITEBACK TO REGISTER 31]
            WB = 2'b00;
            M = 3'b000;
            EX = 2'b00;
            PCSelect = 2'b01;
            Link = 1'b1;
       end
       
       6'h1C: begin // mul
        if (funct == 6'h02) begin
            WB = 2'b10;
            M = 3'b000;
            EX = 2'b10;
        end
       end

       
        
        // Special Cases
        // andi, ori, xori needs to select zero-extension instead of sign-extension
        // bgez, bgtz, blez, bltz [Needs signed comparisons against 0 and different branch conditions]
        // sll, srl [Needs shift operations using Shamt field]
        // jr [Next PC comes from reg]
        // j [Next PC comes from instruction's jump targe]
        // lb, lh, sb, sh needs to tell Data Memory whether to access 8, 16, or 32 bits
    
    endcase
        
 end
    

    
        


endmodule
