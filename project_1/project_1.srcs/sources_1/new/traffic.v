`timescale 1ns / 1ps

module traffic(
    input wire clk_1, reset, C,
    input wire [7:0] counter_33,
    output wire Start_timer_33, start_yellow,
    output wire [1:0] H_display_en, F_display_en,
    output wire [7:0] H_count, F_count,
    output wire H_light_green, H_light_yellow, H_light_red,
    output wire F_light_green, F_light_yellow, F_light_red
);
    localparam IDLE = 3'd0, H_GO = 3'd1, H_WARN = 3'd2,
               F_GO = 3'd3, F_WARN = 3'd4;
    reg [2:0] state, next;

    always @(posedge clk_1 or negedge reset)
        if (!reset) state <= IDLE;
        else state <= next;

    always @* begin
        next = state;
        case (state)
            IDLE:   if (C) next = H_GO;
            H_GO:   if (counter_33 == 4) next = H_WARN;
            H_WARN: if (counter_33 == 1) next = F_GO;
            F_GO:   if (!C || counter_33 == 4) next = F_WARN;
            F_WARN: if (counter_33 == 1) next = IDLE;
            default: next = IDLE;
        endcase
    end

    // Reload on the transition edge. Early detector release still requires
    // exactly three yellow intervals, irrespective of the previous count.
    assign Start_timer_33 = state == IDLE || (state == H_WARN && next == F_GO)
                            || (state == F_WARN && next == IDLE);
    assign start_yellow = state == F_GO && next == F_WARN;
    assign H_light_green = state == IDLE || state == H_GO;
    assign H_light_yellow = state == H_WARN;
    assign H_light_red = !H_light_green && !H_light_yellow;
    assign F_light_green = state == F_GO;
    assign F_light_yellow = state == F_WARN;
    assign F_light_red = !F_light_green && !F_light_yellow;
    assign H_display_en = (state == H_GO || state == H_WARN) ? 2'b00 : 2'b11;
    assign F_display_en = (state == F_GO || state == F_WARN) ? 2'b00 : 2'b11;
    assign H_count = state == H_GO ? counter_33 - 8'd3 : counter_33;
    assign F_count = state == F_GO ? counter_33 - 8'd3 : counter_33;
endmodule
