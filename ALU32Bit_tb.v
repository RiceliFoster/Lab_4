`timescale 1ns / 1ps
module ALU32Bit_tb;
    reg [4:0] ALUControl; reg [31:0] A,B; wire [31:0] ALUResult,ALUResultHigh; wire Zero;
    reg [31:0] values[0:7]; reg [63:0] expected; reg signed [63:0] sa,sb;
    integer op,i,j,k,count;
    ALU32Bit dut(ALUControl,A,B,ALUResult,Zero,ALUResultHigh);
    task check;
        begin
            sa=$signed(A); sb=$signed(B); expected=0;
            case(ALUControl)
                0: expected={32'd0,(A+B)};
                1: expected={32'd0,(A-B)};
                2: expected=sa*sb;
                3: expected=A&B;
                4: expected=A|B;
                5: expected={32'd0,~(A|B)};
                6: expected=A^B;
                7: expected={32'd0,(A<<B[4:0])};
                8: expected=A>>B[4:0];
                9: expected=(sa<sb);
                10: expected=B;
                11: expected=!(A==B);
                12: expected=!(A!=B);
                13: expected=!(sa>=0);
                14: expected=!(sa>0);
                15: expected=!(sa<=0);
                16: expected=!(sa<0);
                default: expected=0;
            endcase
            #1;
            if({ALUResultHigh,ALUResult} !== expected || Zero !== (expected[31:0]==0))
                $fatal(1,"ALU op=%0d A=%h B=%h got=%h expected=%h",ALUControl,A,B,{ALUResultHigh,ALUResult},expected);
            count=count+1;
        end
    endtask
    initial begin
        count=0;
        values[0]=0; values[1]=1; values[2]=32'hffffffff; values[3]=32'h80000000;
        values[4]=32'h7fffffff; values[5]=31; values[6]=32'haaaaaaaa; values[7]=32'h55555555;
        for(op=0;op<32;op=op+1) begin
            ALUControl=op;
            for(i=0;i<8;i=i+1) for(j=0;j<8;j=j+1) begin A=values[i]; B=values[j]; check; end
            for(k=0;k<200;k=k+1) begin A=$random; B=$random; check; end
        end
        for(op=7;op<=8;op=op+1) begin
            ALUControl=op;
            for(i=0;i<32;i=i+1) begin A=32'h80000001; B=i; check; end
        end
        $display("PASS ALU32Bit: %0d cases including signed boundaries, all shifts, invalid controls",count); $finish;
    end
endmodule
