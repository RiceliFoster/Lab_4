`timescale 1ns / 1ps
module RegisterFile_tb;
    reg [4:0] ReadRegister1,ReadRegister2,WriteRegister;
    reg [31:0] WriteData; reg RegWrite,Clk;
    wire [31:0] ReadData1,ReadData2; reg [31:0] expected[0:31];
    integer i,j;
    RegisterFile dut(ReadRegister1,ReadRegister2,WriteRegister,WriteData,RegWrite,Clk,ReadData1,ReadData2);
    task write;
        input [4:0] addr; input [31:0] data; input enable;
        begin
            Clk=0; WriteRegister=addr; WriteData=data; RegWrite=enable; #2;
            Clk=1; #2;
            if(enable && addr!=0) expected[addr]=data;
            Clk=0; #2;
        end
    endtask
    initial begin
        Clk=0; RegWrite=0; ReadRegister1=0; ReadRegister2=0; expected[0]=0;
        for(i=1;i<32;i=i+1) write(i,$random,1);
        write(0,32'hffffffff,1);
        for(i=1;i<32;i=i+1) write(i,32'hdeadbeef,0);
        RegWrite=0;
        for(i=0;i<32;i=i+1) for(j=0;j<32;j=j+1) begin
            Clk=1; #1; ReadRegister1=i; ReadRegister2=j; #1;
            Clk=0; #1;
            if(ReadData1 !== expected[i] || ReadData2 !== expected[j])
                $fatal(1,"Register pair failed %0d %0d",i,j);
        end
        // Outputs must hold between falling edges, including during a write.
        Clk=1; #1; ReadRegister1=1; ReadRegister2=2; #1;
        if(ReadData1 !== expected[31] || ReadData2 !== expected[31]) $fatal(1,"Read not registered");
        Clk=0; #1;
        WriteRegister=1; WriteData=32'h12345678; RegWrite=1; Clk=1; #1;
        if(ReadData1 !== expected[1]) $fatal(1,"Read changed on rising edge");
        Clk=0; #1;
        if(ReadData1 !== 32'h12345678) $fatal(1,"Falling edge did not capture write");
        $display("PASS RegisterFile: all 1024 read pairs, zero, write enable, clock edges"); $finish;
    end
endmodule
