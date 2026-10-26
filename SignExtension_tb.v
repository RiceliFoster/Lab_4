`timescale 1ns / 1ps
module SignExtension_tb;
    reg [15:0] in; wire [31:0] out; integer i;
    SignExtension dut(in, out);
    initial begin
        for (i=0; i<65536; i=i+1) begin
            in=i; #1;
            if ($signed(out) !== $signed(in)) $fatal(1,"Sign extension failed input=%h",in);
        end
        $display("PASS SignExtension: all 65536 inputs"); $finish;
    end
endmodule
