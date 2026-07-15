`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/30 17:40:08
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
    input  wire        clk,        // 100MHz 系统时钟
    input  wire        rst_n,      
    input  wire        key_in,     // 按键输入
    output reg         key_pulse   // 消抖后的高脉冲
);

    // 100MHz 时钟下，20ms 需要计数 2,000,000 次
    localparam CNT_MAX = 25'd2_000_000; 

    reg [24:0] cnt;
    reg        key_reg0;
    reg        key_reg1;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_reg0 <= 1'b1;
            key_reg1 <= 1'b1;
        end else begin
            key_reg0 <= key_in;
            key_reg1 <= key_reg0;
        end
    end

    wire key_changed = (key_reg0 != key_reg1);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt <= 25'd0;
        end else if (key_changed) begin
            cnt <= 25'd0; 
        end else if (cnt < CNT_MAX) begin
            cnt <= cnt + 1'b1; 
        end else begin
            cnt <= cnt; 
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            key_pulse <= 1'b0;
        end else if (cnt == CNT_MAX - 1'b1) begin
            if (key_reg1 == 1'b0) // 确认是按下动作
                key_pulse <= 1'b1; 
            else
                key_pulse <= 1'b0;
        end else begin
            key_pulse <= 1'b0;
        end
    end

endmodule