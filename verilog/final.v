`timescale 1ns / 1ps

module d_flipflop(
    input D,
    input clk,
    input reset,
    output reg Q,
    output Qbar
);

    assign Qbar = ~Q;

    always @(posedge clk) begin
        if (reset)
            Q <= 0;
        else
            Q <= D;
    end
endmodule

module master_slave_dff(
    input D,
    input clk,
    input reset,
    output Q,
    output Qbar
);

    wire Q_master, Qbar_master;

    // Master latch triggered on positive edge of clk
    d_flipflop master (
        .D(D),
        .clk(clk),
        .reset(reset),
        .Q(Q_master),
        .Qbar(Qbar_master)
    );

    // Slave latch triggered on negative edge of clk (inverted clk)
    d_flipflop slave (
        .D(Q_master),
        .clk(~clk),
        .reset(reset),
        .Q(Q),
        .Qbar(Qbar)
    );

endmodule

module carry_lookahead_adder_5bit(
    input  [4:0] A,
    input  [4:0] B,
    input        Cin,
    output [4:0] Sum,
    output       Cout
);

    wire [4:0] G;
    wire [4:0] P;
    wire [4:1] C;

    // Generate and Propagate signals for each bit
    assign G = A & B;
    assign P = A ^ B;

    // Calculate carries using carry lookahead logic
    assign C[1] = G[0] | (P[0] & Cin);
    assign C[2] = G[1] | (P[1] & C[1]);
    assign C[3] = G[2] | (P[2] & C[2]);
    assign C[4] = G[3] | (P[3] & C[3]);

    // Carry out
    assign Cout = G[4] | (P[4] & C[4]);

    // Sum calculation
    assign Sum[0] = P[0] ^ Cin;
    assign Sum[1] = P[1] ^ C[1];
    assign Sum[2] = P[2] ^ C[2];
    assign Sum[3] = P[3] ^ C[3];
    assign Sum[4] = P[4] ^ C[4];

endmodule

module synchronized_carry_lookahead_adder_5bit(
    input  [4:0] A,
    input  [4:0] B,
    input        Cin,
    input        clk,
    input        reset,
    output [4:0] Sum,
    output       Cout
);

    wire [4:0] A_reg, B_reg;
    wire       Cin_reg;
    wire [4:0] Sum_reg;
    wire       Cout_reg;

    // Input flipflops for A and B bits
    genvar i;
    generate
        for (i=0; i<5; i=i+1) begin : input_ff
            master_slave_dff ffA (
                .D(A[i]),
                .clk(clk),
                .reset(reset),
                .Q(A_reg[i]),
                .Qbar() // unused
            );

            master_slave_dff ffB (
                .D(B[i]),
                .clk(clk),
                .reset(reset),
                .Q(B_reg[i]),
                .Qbar() // unused
            );
        end
    endgenerate

    // Input flipflop for Cin
    master_slave_dff ffCin (
        .D(Cin),
        .clk(clk),
        .reset(reset),
        .Q(Cin_reg),
        .Qbar()
    );

    // Carry lookahead adder instance with registered inputs
    carry_lookahead_adder_5bit cla (
        .A(A_reg),
        .B(B_reg),
        .Cin(Cin_reg),
        .Sum(Sum_reg),
        .Cout(Cout_reg)
    );

    // Output flipflops for Sum bits
    generate
        for (i=0; i<5; i=i+1) begin : output_ff
            master_slave_dff ffSum (
                .D(Sum_reg[i]),
                .clk(clk),
                .reset(reset),
                .Q(Sum[i]),
                .Qbar() // unused
            );
        end
    endgenerate

    // Output flipflop for Cout
    master_slave_dff ffCout (
        .D(Cout_reg),
        .clk(clk),
        .reset(reset),
        .Q(Cout),
        .Qbar()
    );

endmodule
