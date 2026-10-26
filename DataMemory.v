`timescale 1ns / 1ps
// 1024 words = 4096 bytes. Word-only interface from the supplied template.
module DataMemory(input [31:0] Address, WriteData, input Clk, MemWrite, MemRead,
    output reg [31:0] ReadData);
    reg [31:0] memory [0:1023];
    // Memory is undefined until written or initialized by the future CPU program.
    always @(posedge Clk)
        if (MemWrite) memory[Address[11:2]] <= WriteData;
    always @* begin
        ReadData = 32'd0;
        if (MemRead) ReadData = memory[Address[11:2]];
    end
endmodule
