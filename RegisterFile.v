`timescale 1ns / 1ps
// Student(s): fill in team names before submission.
// Template requires rising-edge writes and falling-edge registered reads.
module RegisterFile(input [4:0] ReadRegister1, ReadRegister2, WriteRegister,
    input [31:0] WriteData, input RegWrite, Clk,
    output reg [31:0] ReadData1, ReadData2);
    reg [31:0] registers [0:31];
    // No reset port was provided. Nonzero registers are undefined until written.
    // MIPS register zero always reads zero and ignores writes.
    always @(posedge Clk)
        if (RegWrite && WriteRegister != 5'd0)
            registers[WriteRegister] <= WriteData;
    always @(negedge Clk) begin
        ReadData1 <= (ReadRegister1 == 0) ? 32'd0 : registers[ReadRegister1];
        ReadData2 <= (ReadRegister2 == 0) ? 32'd0 : registers[ReadRegister2];
    end
endmodule
