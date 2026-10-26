`timescale 1ns / 1ps
module Mux32Bit2To1_tb;
    reg [31:0] inA,inB; reg sel; wire [31:0] out; integer i,j;
    Mux32Bit2To1 dut(out,inA,inB,sel);
    task check;
        begin
            sel=0; #1; if(out !== inA) $fatal(1,"MUX A failed");
            sel=1; #1; if(out !== inB) $fatal(1,"MUX B failed");
        end
    endtask
    initial begin
        for(i=0;i<32;i=i+1) begin inA=32'b1<<i; inB=~inA; check; end
        for(j=0;j<1000;j=j+1) begin inA=$random; inB=$random; check; end
        $display("PASS Mux32Bit2To1: both selects, walking bits, 1000 random pairs"); $finish;
    end
endmodule
