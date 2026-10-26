`timescale 1ns / 1ps
// Control mapping is documented in README.md. Match it in the ALU controller.
// ALUSelect expanded to 5 bits; extra output provides product bits [63:32].
// For shifts: A is the value, B[4:0] is the shift amount.
module ALU32Bit(input [4:0] ALUSelect, input [31:0] A, B,
    output reg [31:0] ALUResult, output Zero,
    output reg [31:0] ALUResultHigh);
    reg signed [63:0] product;
    always @* begin
        ALUResult = 32'd0;
        ALUResultHigh = 32'd0;
        product = 64'sd0;
        case (ALUSelect)
            5'd0: ALUResult = A + B; // add
            5'd1: ALUResult = A - B; // subtract
            5'd2: begin
                // Extend operands explicitly to retain the full signed product.
                product = $signed({{32{A[31]}}, A}) * $signed({{32{B[31]}}, B});
                ALUResult = product[31:0];
                ALUResultHigh = product[63:32];
            end
            5'd3: ALUResult = A & B;
            5'd4: ALUResult = A | B;
            5'd5: ALUResult = ~(A | B);
            5'd6: ALUResult = A ^ B;
            5'd7: ALUResult = A << B[4:0];
            5'd8: ALUResult = A >> B[4:0];
            5'd9: ALUResult = {31'd0, ($signed(A) < $signed(B))};
            5'd10: ALUResult = B;
            // Branch results encode a true predicate as zero, so Zero is taken.
            5'd11: ALUResult = (A == B) ? 32'd0 : 32'd1;
            5'd12: ALUResult = (A != B) ? 32'd0 : 32'd1;
            5'd13: ALUResult = ($signed(A) >= 0) ? 32'd0 : 32'd1;
            5'd14: ALUResult = ($signed(A) > 0) ? 32'd0 : 32'd1;
            5'd15: ALUResult = ($signed(A) <= 0) ? 32'd0 : 32'd1;
            5'd16: ALUResult = ($signed(A) < 0) ? 32'd0 : 32'd1;
            default: begin ALUResult = 32'd0; ALUResultHigh = 32'd0; end
        endcase
    end
    assign Zero = (ALUResult == 32'd0);
endmodule
