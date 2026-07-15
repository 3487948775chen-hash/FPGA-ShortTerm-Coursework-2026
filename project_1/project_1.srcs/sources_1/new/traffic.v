`timescale 1ns / 1ps

module traffic(
    input clk_1,
    input reset,
    input C,               // 传感器/按键请求 (1为有效)
    input [7:0] counter_33,
    output reg Start_timer_33,
    output reg [1:0] H_display_en,
    output reg [7:0] H_count,
    output reg [1:0] F_display_en,
    output reg [7:0] F_count,
    output reg H_light_green, H_light_yellow, H_light_red,
    output reg F_light_green, F_light_yellow, F_light_red  
);

    // --- 状态编码 ---
    parameter H_green      = 4'b0001;
    parameter H_green_wait = 4'b0010;
    parameter H_yellow     = 4'b0100;
    parameter F_green      = 4'b1000;
    parameter F_yellow     = 4'b1100;

    parameter YES = 1'b1, NO = 1'b0;
    parameter ON  = 1'b1, OFF = 1'b0;
    parameter DISPLAY_ON  = 2'b00;
    parameter DISPLAY_OFF = 2'b11;

    reg [3:0] state, next_state;

    // --- 第一段：同步时序逻辑 (状态寄存器) ---
    always @(posedge clk_1 or negedge reset) begin
        if (!reset) 
            state <= H_green;
        else 
            state <= next_state;
    end
    
    // --- 第二段：组合逻辑 (次态逻辑) ---
    always @(*) begin
        case(state)
            H_green:      next_state = (C == 1) ? H_green_wait : H_green;
            H_green_wait: next_state = (counter_33 == 8'd4) ? H_yellow : H_green_wait;
            H_yellow:     next_state = (counter_33 == 8'd1) ? F_green : H_yellow; // 减到1跳，黄灯正好3秒
            F_green:      next_state = (C == 0 || counter_33 == 8'd4) ? F_yellow : F_green;
            F_yellow:     next_state = (counter_33 == 8'd1) ? H_green : F_yellow;
            default:      next_state = H_green;
        endcase
    end

    // --- 第三段：同步时序逻辑 (输出逻辑) ---
    always @(posedge clk_1 or negedge reset) begin
        if (!reset) begin
            H_light_green <= ON; H_light_yellow <= OFF; H_light_red <= OFF;
            F_light_green <= OFF; F_light_yellow <= OFF; F_light_red <= ON;
            Start_timer_33 <= YES;
            H_display_en <= DISPLAY_OFF;
            F_display_en <= DISPLAY_OFF;
            H_count <= 8'd0;
            F_count <= 8'd0;
        end else begin
            
            // --- 精确复位脉冲 (解决你说的选择性复位) ---
            if ( (state == H_green && next_state == H_green_wait) || 
                 (state == H_yellow && next_state == F_green)     || 
                 (state == F_yellow && next_state == H_green) ) 
                Start_timer_33 <= YES;
            else 
                Start_timer_33 <= NO;

            // --- 灯光与显示控制 (使用 next_state 预判，消除延迟) ---
            case(next_state)
                H_green: begin
                    H_light_green <= ON; H_light_yellow <= OFF; H_light_red <= OFF;
                    F_light_green <= OFF; F_light_yellow <= OFF; F_light_red <= ON;
                    H_display_en <= DISPLAY_OFF; F_display_en <= DISPLAY_OFF;
                end

                H_green_wait: begin
                    H_light_green <= ON; H_light_yellow <= OFF; H_light_red <= OFF;
                    F_light_green <= OFF; F_light_yellow <= OFF; F_light_red <= ON;
                    F_display_en <= DISPLAY_OFF;
                    // 显示逻辑：32-4 秒区间显示 29-1
                    if(counter_33 <= 8'd32 && counter_33 >= 8'd4) begin
                        H_count <= counter_33 - 8'd3; 
                        H_display_en <= DISPLAY_ON;
                    end else H_display_en <= DISPLAY_OFF;
                end

                H_yellow: begin
                    H_light_green <= OFF; H_light_yellow <= ON; H_light_red <= OFF;
                    F_light_red <= ON;
                    H_count <= counter_33;  // 显示 3, 2, 1
                    H_display_en <= DISPLAY_ON;
                    F_display_en <= DISPLAY_OFF;
                end

                F_green: begin
                    H_light_red <= ON; H_light_yellow <= OFF;
                    F_light_green <= ON; F_light_yellow <= OFF; F_light_red <= OFF;
                    H_display_en <= DISPLAY_OFF;
                    if(counter_33 <= 8'd32 && counter_33 >= 8'd4) begin
                        F_count <= counter_33 - 8'd3;
                        F_display_en <= DISPLAY_ON;
                    end else F_display_en <= DISPLAY_OFF;
                end

                F_yellow: begin
                    F_light_green <= OFF; F_light_yellow <= ON; F_light_red <= OFF;
                    F_count <= counter_33;  // 显示 3, 2, 1
                    F_display_en <= DISPLAY_ON;
                    H_display_en <= DISPLAY_OFF;
                end
                default: ;
            endcase
        end
    end
endmodule