`timescale 1ns / 1ps
// 1024 words = 4096 bytes. Word-only interface from the supplied template.
module DataMemory(input [31:0] Address, WriteData, input Clk, MemWrite, MemRead, input [2:0] MemSize,
    output reg [31:0] ReadData);
    reg [31:0] memory [0:1023];
    reg [7:0] ByteData;
    reg [15:0] HalfData;
    // Memory is undefined until written or initialized by the future CPU program.
    
    
    
    always @(posedge Clk)
        if (MemWrite) begin 
        
        case (MemSize)
        
            3'b001: begin // sw 
                memory[Address[11:2]] <= WriteData; // Write 32 bits for word
            end
            
            3'b010: begin // sh
                memory[Address[11:2]][16 * Address[1] +: 16] // starting bit +: number of bits // write 16 bits while saving other bits
                // Uses +: to calculate dynamically (starts at 16, goes through 16 * address)
                    <= WriteData[15:0]; 
            end
            
            3'b100: begin // sb
            memory[Address[11:2]][8 * Address[1:0] +: 8] // write 8 bits while preserving other bits
                <= WriteData[7:0];
            end
        
         endcase
      end  
            
    always @(*) begin
         
        ReadData = 32'b0;
        ByteData = 8'b0;
        HalfData = 16'b0; 
        
        if (MemRead) begin
        
           case (MemSize)
           
           3'b001: begin // lw // read 32 bits (word)
                ReadData = memory[Address[11:2]];
            end
            
            3'b010: begin // lh // read 16 bits and sign extend
                HalfData = 
                    memory[Address[11:2]][16 * Address[1] +: 16];
                    
                ReadData = {{16{HalfData[15]}}, HalfData}; // Sign extension (extend a 16 bit value into 32 bits)
            end
                
            3'b100: begin // lb
                ByteData = 
                    memory[Address[11:2]][8 * Address[1:0] +: 8];
                
                ReadData = {{24{ByteData[7]}}, ByteData}; // Sign extension (extend an 8 bit value into 32 bits)
            end
        endcase
       end
    end
endmodule
