`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2026/05/13 09:24:20
// Design Name:
// Module Name: traffic_top
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////


// The archived board constraints have no detector pin. Default to an
// asserted request, and drive C directly in the controller test bench.
module traffic_top #(parameter REQUEST = 1'b1) (
    input clk,
    input reset,
    output H_light_green,
    output H_light_yellow,
    output H_light_red,
    output V_light_green,
    output V_light_yellow,
    output V_light_red,
    output [3:0] an,
    output [7:0] sseg,
    output [7:0] counter

    );

    wire clk_200;
    wire clk_1;
    clk_div U1(
        .clk_100M(clk),
        .reset(reset),
        .clk_200(clk_200),
        .clk_1(clk_1)
    );

    wire Start_timer_33, start_yellow;
    wire [7:0] counter_33;
    counter U2(
        .clk_1(clk_1),
        .reset(reset),
        .Start_timer_33(Start_timer_33),
        .start_yellow(start_yellow),
        .counter_33(counter_33)
    );

    wire [1:0] H_display_en;
    wire [1:0] V_display_en;
    wire [7:0] H_count;
    wire [7:0] V_count;

    traffic U3(
        .C(REQUEST),
        .clk_1(clk_1),
        .reset(reset),
        .counter_33(counter_33),
        .Start_timer_33(Start_timer_33),
        .start_yellow(start_yellow),
        .H_display_en(H_display_en),
        .H_count(H_count),
        .F_display_en(V_display_en),
        .F_count(V_count),
        .H_light_green(H_light_green),
        .H_light_yellow(H_light_yellow),
        .H_light_red(H_light_red),
        .F_light_green(V_light_green),
        .F_light_yellow(V_light_yellow),
        .F_light_red(V_light_red)
    );

    wire [7:0] H_bcd;
    wire [7:0] V_bcd;
    bin2bcd U4(
        .data_bin({6'b0, H_count}),
        .data_bcd(H_bcd)
    );

    bin2bcd U5(
        .data_bin({6'b0, V_count}),
        .data_bcd(V_bcd)
    );
    bin2bcd U6(
        .data_bin({6'b0, counter_33}),
        .data_bcd(counter)
    );

    display U7(
        .clk_200(clk_200),
        .hex3(H_bcd[7:4]),
        .hex2(H_bcd[3:0]),
        .hex1(V_bcd[7:4]),
        .hex0(V_bcd[3:0]),
        .display_en({H_display_en,V_display_en}),
        .an(an),
        .sseg(sseg)
    );

endmodule
