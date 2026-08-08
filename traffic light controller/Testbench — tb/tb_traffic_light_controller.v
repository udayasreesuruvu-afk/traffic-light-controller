`timescale 1ns/1ps

module tb_traffic_light_controller;

    reg       clk;
    reg       reset;

    wire [2:0] road_a;
    wire [2:0] road_b;

    // Instantiate DUT
    traffic_light_controller uut (
        .clk    (clk),
        .reset  (reset),
        .road_a (road_a),
        .road_b (road_b)
    );

    // 10 ns clock period
    always #5 clk = ~clk;

    initial begin

        // Generate waveform
        $dumpfile("traffic_light_controller.vcd");
        $dumpvars(0, tb_traffic_light_controller);

        // Initial values
        clk   = 1'b0;
        reset = 1'b1;

        $display("==================================================");
        $display("       TRAFFIC LIGHT CONTROLLER TEST");
        $display("==================================================");
        $display("Time\tReset\tRoad A\tRoad B");
        $display("--------------------------------------------------");

        $monitor("%0t\t%b\t%b\t%b",
                 $time,
                 reset,
                 road_a,
                 road_b);

        // Reset
        #12;
        reset = 1'b0;

        // Run for several state changes
        #80;

        $display("--------------------------------------------------");
        $display("Simulation completed successfully.");

        $finish;

    end

endmodule