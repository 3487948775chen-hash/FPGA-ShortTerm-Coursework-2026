`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/30 15:37:43
// Design Name: 
// Module Name: key_debounce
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


module key_debounce(
    input  wire        clk,        // 50MHz 主时钟
    input  wire        rst_n,      // 复位信号（低电平有效）
    input  wire        key_in,     // 机械按键输入（按下为0，松开为1）
    output reg         key_pulse   // 消抖后输出的按键触发脉冲（高脉冲有效）
);

    // 20ms 计数器参数 (50MHz 时钟下)
    localparam CNT_MAX = 24'd1_000_000; 

    reg [23:0] cnt;
    reg        key_reg0;
    reg        key_reg1;

    // 异步信号同步化，并检测边缘
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_reg0 <= 1'b1;
            key_reg1 <= 1'b1;
        end else begin
            key_reg0 <= key_in;
            key_reg1 <= key_reg0;
        end
    end

    // 检测到电平变化时（无论是上升沿还是下降沿），说明在抖动或刚动作
    wire key_changed = (key_reg0 != key_reg1);

    // 20ms 稳定计数逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt <= 24'd0;
        end else if (key_changed) begin
            cnt <= 24'd0; // 有抖动或变化，重新计数
        end else if (cnt < CNT_MAX) begin
            cnt <= cnt + 1'b1; // 电平稳定，计数器递增
        end else begin
            cnt <= cnt; // 计满保持
        end
    end

    // 计满 20ms 的瞬间，捕获按键电平
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_pulse <= 1'b0;
        end else if (cnt == CNT_MAX - 1'b1) begin
            // 计满 20ms 且当前稳定状态为低电平（即按键确实被按下了）
            if (key_reg1 == 1'b0)
                key_pulse <= 1'b1; // 产生一个时钟周期的有效高脉冲
            else
                key_pulse <= 1'b0;
        end else begin
            key_pulse <= 1'b0;
        end
    end

endmodule
