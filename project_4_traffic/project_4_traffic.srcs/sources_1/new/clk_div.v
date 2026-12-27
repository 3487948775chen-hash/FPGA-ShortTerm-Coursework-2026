`timescale 1ns / 1ps

// One cycle enables. No fabric-generated clocks. CLK_HZ must be a multiple
// of 200 and at least 400. Only test benches override the 100 MHz default.
module clk_div #(parameter integer CLK_HZ = 100_000_000) (
    input wire clk, reset,
    output wire scan_tick, second_tick
);
    localparam integer PERIOD = CLK_HZ / 200;
    reg [$clog2(PERIOD)-1:0] cycles;
    reg [7:0] scans;

    assign scan_tick = cycles == PERIOD - 1;
    assign second_tick = scan_tick && scans == 199;

    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            cycles <= 0;
            scans <= 0;
        end else if (scan_tick) begin
            cycles <= 0;
            scans <= second_tick ? 8'd0 : scans + 1'b1;
        end else begin
            cycles <= cycles + 1'b1;
        end
    end
endmodule
