`timescale 1ns / 1ps
module counter(
    input wire clk_1, reset, Start_timer_33, start_yellow,
    output reg [7:0] counter_33
);
    always @(posedge clk_1 or negedge reset) begin
        if (!reset) counter_33 <= 8'd33;
        else if (Start_timer_33) counter_33 <= 8'd33;
        else if (start_yellow) counter_33 <= 8'd3;
        else if (counter_33 > 1) counter_33 <= counter_33 - 1'b1;
    end
endmodule
