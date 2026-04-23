`timescale 1ns / 1ps

module tb_synchronized_carry_lookahead_adder_5bit();
    reg [4:0] A, B;
    reg       Cin, clk, reset;
    wire [4:0] Sum;
    wire       Cout;

    synchronized_carry_lookahead_adder_5bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .clk(clk),
        .reset(reset),
        .Sum(Sum),
        .Cout(Cout)
    );

    // Clock generation: 10 ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_synchronized_carry_lookahead_adder_5bit.vcd");
        $dumpvars(0, tb_synchronized_carry_lookahead_adder_5bit);

        // Initialize inputs
        A = 0; B = 0; Cin = 0; reset = 1;
        #20;
        reset = 0;

        // Test vectors with sufficient time for input and output flipflops to capture
        A = 5'b00001; B = 5'b00001; Cin = 0; #40;  // Sum = 2
        A = 5'b00011; B = 5'b00101; Cin = 0; #40;  // Sum = 8
        A = 5'b11111; B = 5'b00001; Cin = 1; #40;  // Sum = 1, Cout=1 (carry generate)
        A = 5'b10101; B = 5'b01010; Cin = 0; #40;  // Sum = 11111
        A = 5'b11111; B = 5'b11111; Cin = 1; #40;  // Max values

        // Reset test
        reset = 1; #20;
        reset = 0; #20;

        // Final test vector
        A = 5'b01010; B = 5'b00101; Cin = 1; #40;

        $finish;
    end

endmodule
