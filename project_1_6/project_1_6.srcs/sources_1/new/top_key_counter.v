`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/30 15:42:28
// Design Name: 
// Module Name: top_key_counter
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


module top_key_counter(
    input  wire       clk_50M,     // 50MHz 时钟 (W19)
    input  wire       key_in,      // 按键输入 (如 KEY0: F4)
    input  wire       sw_rst,      // 复位开关 (如 SW0: AA19，UP为高电平，这里作为系统复位)
    output reg  [7:0] led_out      // 8个LED显示计数值 (D7-D0)
);

    wire sys_rst_n = ~sw_rst; // 将开关信号转换为低电平有效复位
    wire key_ok_pulse;

    // 实例化消抖模块
    key_debounce u_key_debounce (
        .clk       (clk_50M),
        .rst_n     (sys_rst_n),
        .key_in    (key_in),
        .key_pulse (key_ok_pulse)
    );

    // 计数器逻辑：每当收到一个干净的按键脉冲，计数器加 1
    always @(posedge clk_50M or negedge sys_rst_n) begin
        if (!sys_rst_n) begin
            led_out <= 8'b0000_0000;
        end else if (key_ok_pulse) begin
            led_out <= led_out + 1'b1; // 计数加一，并通过二进制直接显示在8个LED上
        end
    end

endmodule