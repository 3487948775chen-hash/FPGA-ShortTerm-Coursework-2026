`timescale 1ns / 1ps

module counter(
    input wire clk, reset, second_tick,
    output reg [7:0] counter_33
);
    always @(posedge clk or negedge reset) begin
        if (!reset) counter_33 <= 8'd33;
        else if (second_tick)
            counter_33 <= (counter_33 <= 1) ? 8'd33 : counter_33 - 1'b1;
    end
endmodule
