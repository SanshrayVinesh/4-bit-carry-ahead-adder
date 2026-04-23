`timescale 1ns / 1ps

module tb_master_slave_dff();
    reg D, clk, reset;
    wire Q, Qbar;

    master_slave_dff uut (
        .D(D),
        .clk(clk),
        .reset(reset),
        .Q(Q),
        .Qbar(Qbar)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;  // 10 ns period

    initial begin
        $dumpfile("tb_master_slave_dff.vcd");
        $dumpvars(0, tb_master_slave_dff);

        // Initialize signals
        D = 0;
        reset = 1;
        #10;

        reset = 0;

        // Test sequence
        D = 1; #20;    // Allow one full clock cycle (rising + falling edges)
        D = 0; #20;
        D = 1; #20;
        D = 1; #20;
        D = 0; #20;

        reset = 1; #10;    // Reset active for one period

        reset = 0; #20;

        D = 1; #20;

        $finish;
    end
endmodule
