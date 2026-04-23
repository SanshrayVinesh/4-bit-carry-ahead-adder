`timescale 1ns / 1ps

module tb_cla_5bit();
    reg [4:0] A, B;
    reg Cin;
    wire [4:0] Sum;
    wire Cout;

    // Instantiate the CLA adder
    carry_lookahead_adder_5bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        $dumpfile("cla_5bit_tb.vcd");
        $dumpvars(0, tb_cla_5bit);

        // Test case 1: 0 + 0 + carry-in=0
        A = 5'b00000; B = 5'b00000; Cin = 0; #10;

        // Test case 2: 31 + 31 + carry-in=0
        A = 5'b11111; B = 5'b11111; Cin = 0; #10;

        // Test case 3: 16 + 15 + carry-in=1
        A = 5'b10000; B = 5'b01111; Cin = 1; #10;

        // Test case 4: 10 + 21 + carry-in=0
        A = 5'b01010; B = 5'b10101; Cin = 0; #10;

        // Test case 5: 0 + 0 + carry-in=1
        A = 5'b00000; B = 5'b00000; Cin = 1; #10;

        $finish;
    end
endmodule
