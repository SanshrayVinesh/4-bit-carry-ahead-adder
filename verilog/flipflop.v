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
