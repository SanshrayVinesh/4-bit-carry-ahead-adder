`timescale 1ns / 1ps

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
