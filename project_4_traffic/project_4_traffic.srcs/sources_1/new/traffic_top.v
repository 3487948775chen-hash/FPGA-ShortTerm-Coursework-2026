`timescale 1ns / 1ps

module traffic_top #(parameter integer CLK_HZ = 100_000_000) (
    input wire clk, reset,
    output wire H_light_green, H_light_yellow, H_light_red,
    output wire V_light_green, V_light_yellow, V_light_red,
    output wire [3:0] an,
    output wire [7:0] sseg, counter
);
    // Asynchronous assertion, two-stage synchronous release.
    (* ASYNC_REG = "TRUE" *) reg [1:0] reset_pipe;
    always @(posedge clk or negedge reset) begin
        if (!reset) reset_pipe <= 2'b00;
        else reset_pipe <= {reset_pipe[0], 1'b1};
    end
    wire run = reset_pipe[1];
    wire scan_tick, second_tick;
    wire [7:0] counter_33, H_count, V_count, H_bcd, V_bcd;
    wire [1:0] H_display_en, V_display_en;

    clk_div #(.CLK_HZ(CLK_HZ)) timing (
        .clk(clk), .reset(run), .scan_tick(scan_tick), .second_tick(second_tick)
    );
    counter timer (
        .clk(clk), .reset(run), .second_tick(second_tick), .counter_33(counter_33)
    );
    traffic controller (
        .clk(clk), .reset(run), .second_tick(second_tick), .counter_33(counter_33),
        .H_count(H_count), .V_count(V_count),
        .H_display_en(H_display_en), .V_display_en(V_display_en),
        .H_light_green(H_light_green), .H_light_yellow(H_light_yellow),
        .H_light_red(H_light_red), .V_light_green(V_light_green),
        .V_light_yellow(V_light_yellow), .V_light_red(V_light_red)
    );
    bin2bcd horizontal (.data_bin({6'b0, H_count}), .data_bcd(H_bcd));
    bin2bcd vertical (.data_bin({6'b0, V_count}), .data_bcd(V_bcd));
    bin2bcd remaining (.data_bin({6'b0, counter_33}), .data_bcd(counter));

    display digits (
        .clk(clk), .reset(run), .scan_tick(scan_tick),
        .hex3(H_bcd[7:4]), .hex2(H_bcd[3:0]),
        .hex1(V_bcd[7:4]), .hex0(V_bcd[3:0]),
        .display_en({H_display_en, V_display_en}), .an(an), .sseg(sseg)
    );
endmodule
