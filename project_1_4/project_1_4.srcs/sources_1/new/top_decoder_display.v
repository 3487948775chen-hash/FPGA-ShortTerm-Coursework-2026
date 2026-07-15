`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 21:01:46
// Design Name: 
// Module Name: top_decoder_display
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


module top_decoder_display (
    input  wire       clk,         // 板载系统时钟（对应io.txt中的时钟引脚）
    input  wire [2:0] sw,          // 3个拨码开关输入 (SW2, SW1, SW0)
    output reg  [7:0] led,         // 8个LED灯输出 (LED7 ~ LED0)
    output reg  [7:0] seg_data,    // 数码管段选信号
    output wire [3:0] seg_an       // 数码管位选信号
);

    // ==========================================
    // 1. 分频器逻辑：将 50MHz 时钟分频至约 1kHz
    // ==========================================
    reg [15:0] clk_cnt = 16'd0;
    reg        clk_1khz = 1'b0;
    
    // 50MHz / 1kHz = 50,000。翻转一次需要 25,000 个周期
    parameter CLK_DIV = 25000; 

    always @(posedge clk) begin
        if (clk_cnt >= (CLK_DIV - 1)) begin
            clk_cnt  <= 16'd0;
            clk_1khz <= ~clk_1khz; // 时钟翻转
        end else begin
            clk_cnt  <= clk_cnt + 1'b1;
        end
    end

    // ==========================================
    // 2. 数码管位选控制 (使用分频后的 1kHz 时钟)
    // ==========================================
    // 依然让最右边的第4个亮起 (CS3)，低电平有效
    assign seg_an = 4'b0111; 

    // ==========================================
    // 3. 时序逻辑：在慢时钟的上升沿锁存输入，防止开关抖动
    // ==========================================
    reg [2:0] sw_reg;
    always @(posedge clk_1khz) begin
        sw_reg <= sw; // 隔 1ms 才采样一次开关状态，天然去抖
    end

    // ==========================================
    // 4. 3-8 译码器逻辑 (基于采样后的稳定开关 sw_reg)
    // ==========================================
    always @(*) begin
        case (sw_reg)
            3'b000: led = 8'b0000_0001; // LED0 亮
            3'b001: led = 8'b0000_0010; // LED1 亮
            3'b010: led = 8'b0000_0100; // LED2 亮
            3'b011: led = 8'b0000_1000; // LED3 亮
            3'b100: led = 8'b0001_0000; // LED4 亮
            3'b101: led = 8'b0010_0000; // LED5 亮
            3'b110: led = 8'b0100_0000; // LED6 亮
            3'b111: led = 8'b1000_0000; // LED7 亮
            default: led = 8'b0000_0000;
        endcase
    end

    // ==========================================
    // 5. 数码管显示逻辑
    // ==========================================
    always @(*) begin
        case (sw_reg)
            3'b000: seg_data = 8'b0011_1111; // '0'
            3'b001: seg_data = 8'b0000_0110; // '1'
            3'b010: seg_data = 8'b0101_1011; // '2'
            3'b011: seg_data = 8'b0100_1111; // '3'
            3'b100: seg_data = 8'b0110_0110; // '4'
            3'b101: seg_data = 8'b0110_1101; // '5'
            3'b110: seg_data = 8'b0111_1101; // '6'
            3'b111: seg_data = 8'b0000_0111; // '7'
            default: seg_data = 8'b0000_0000;
        endcase
    end

endmodule