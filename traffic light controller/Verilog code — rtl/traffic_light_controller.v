`timescale 1ns/1ps

module traffic_light_controller (
    input  wire       clk,
    input  wire       reset,

    output reg [2:0]  road_a,
    output reg [2:0]  road_b
);

    // Light encoding
    // 3'b100 = Red
    // 3'b010 = Yellow
    // 3'b001 = Green

    // FSM states
    localparam S_A_GREEN  = 3'd0;
    localparam S_A_YELLOW = 3'd1;
    localparam S_B_GREEN  = 3'd2;
    localparam S_B_YELLOW = 3'd3;

    reg [2:0] state;
    reg [2:0] next_state;

    // State transition
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= S_A_GREEN;
        else
            state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (state)

            S_A_GREEN:
                next_state = S_A_YELLOW;

            S_A_YELLOW:
                next_state = S_B_GREEN;

            S_B_GREEN:
                next_state = S_B_YELLOW;

            S_B_YELLOW:
                next_state = S_A_GREEN;

            default:
                next_state = S_A_GREEN;

        endcase
    end

    // Output logic
    always @(*) begin

        // Default: both roads red
        road_a = 3'b100;
        road_b = 3'b100;

        case (state)

            // Road A green, Road B red
            S_A_GREEN: begin
                road_a = 3'b001;
                road_b = 3'b100;
            end

            // Road A yellow, Road B red
            S_A_YELLOW: begin
                road_a = 3'b010;
                road_b = 3'b100;
            end

            // Road A red, Road B green
            S_B_GREEN: begin
                road_a = 3'b100;
                road_b = 3'b001;
            end

            // Road A red, Road B yellow
            S_B_YELLOW: begin
                road_a = 3'b100;
                road_b = 3'b010;
            end

            default: begin
                road_a = 3'b100;
                road_b = 3'b100;
            end

        endcase
    end

endmodule