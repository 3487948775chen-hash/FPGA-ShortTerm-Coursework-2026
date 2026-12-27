`timescale 1ns / 1ps

// Each direction receives 30 green and 3 yellow ticks. The cross street
// remains red. Only the final 15 counts of a light are shown.
module traffic(
    input wire clk, reset, second_tick,
    input wire [7:0] counter_33,
    output wire [1:0] H_display_en, V_display_en,
    output wire [7:0] H_count, V_count,
    output wire H_light_green, H_light_yellow, H_light_red,
    output wire V_light_green, V_light_yellow, V_light_red
);
    reg vertical;
    always @(posedge clk or negedge reset) begin
        if (!reset) vertical <= 1'b0;
        else if (second_tick && counter_33 == 1) vertical <= ~vertical;
    end

    wire yellow = counter_33 <= 3;
    assign H_light_red = vertical;
    assign V_light_red = !vertical;
    assign H_light_green = !vertical && !yellow;
    assign V_light_green = vertical && !yellow;
    assign H_light_yellow = !vertical && yellow;
    assign V_light_yellow = vertical && yellow;

    wire [7:0] active_count = yellow ? counter_33 : counter_33 - 8'd3;
    assign H_count = vertical ? counter_33 : active_count;
    assign V_count = vertical ? active_count : counter_33;
    assign H_display_en = (H_count <= 15) ? 2'b00 : 2'b11;
    assign V_display_en = (V_count <= 15) ? 2'b00 : 2'b11;
endmodule
