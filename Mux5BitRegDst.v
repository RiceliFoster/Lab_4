`timescale 1ns / 1ps
// Select A when sel=0; select B when sel=1.
module Mux5Bit2To1_RegDst(output reg [4:0] out, input [4:0] inA, inB, input sel);
    always @* out = sel ? inB : inA;
endmodule
