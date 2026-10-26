`timescale 1ns / 1ps
module DataMemory_tb;
    reg [31:0] Address,WriteData; reg Clk,MemWrite,MemRead;
    wire [31:0] ReadData; reg [31:0] expected[0:1023]; integer i;
    DataMemory dut(Address,WriteData,Clk,MemWrite,MemRead,ReadData);
    initial begin
        Clk=0; MemWrite=1; MemRead=0;
        for(i=0;i<1024;i=i+1) begin
            Address=i*4; WriteData=$random; expected[i]=WriteData; #1;
            Clk=1; #1; Clk=0; #1;
            if(ReadData !== 0) $fatal(1,"Disabled read failed");
        end
        MemWrite=0; MemRead=1;
        for(i=0;i<1024;i=i+1) begin
            Address=i*4; #1; if(ReadData !== expected[i]) $fatal(1,"Memory word %0d",i);
            WriteData=0; Clk=1; #1; Clk=0; #1;
            if(ReadData !== expected[i]) $fatal(1,"Disabled write changed memory");
        end
        Address=0; #1; WriteData=32'hcafebabe; MemWrite=1; #1;
        if(ReadData !== expected[0]) $fatal(1,"Write happened before rising edge");
        Clk=1; #1; if(ReadData !== WriteData) $fatal(1,"Read after write failed");
        MemWrite=0; Address=4092; #1;
        if(ReadData !== expected[1023]) $fatal(1,"Async read failed");
        MemRead=0; #1; if(ReadData !== 0) $fatal(1,"Disabled read failed");
        $display("PASS DataMemory: all 1024 words, enables, edge timing, async reads"); $finish;
    end
endmodule
