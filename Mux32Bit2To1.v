`timescale 1ns / 1ps
// Select A when sel=0; select B when sel=1.
module Mux32Bit2To1_PCSrc(output reg [31:0] out, input [31:0] inA, inB, input sel);
    always @* out = sel ? inB : inA;
endmodule



