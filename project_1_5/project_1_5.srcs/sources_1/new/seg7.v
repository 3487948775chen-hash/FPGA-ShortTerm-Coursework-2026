`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 19:31:12
// Design Name: 
// Module Name: seg7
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


// 四位共阴数码管驱动模块
module seg7(
    input clk,
    input rst_n,
    input [3:0] dp_in,
    input [15:0] data_in,
    output reg [3:0] an,
    output reg [7:0] seg
);

reg [1:0] cnt;
reg [3:0] data_reg;
reg dp_reg;
reg [6:0] seg_data; // 用于组合逻辑译码的临时变量

// 1. 时序逻辑：负责分时复用（扫描计数与数据锁存）
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        cnt      <= 2'b00;
        an       <= 4'b1111; // 全灭
        data_reg <= 4'b0000;
        dp_reg   <= 1'b0;
    end else begin
        cnt <= cnt + 1'b1;
        case(cnt)
            2'b00: begin
                an       <= 4'b0111; // 点亮第 0 位
                data_reg <= data_in[3:0];
                dp_reg   <= dp_in[0];
            end
            2'b01: begin
                an       <= 4'b1011; // 点亮第 1 位
                data_reg <= data_in[7:4];
                dp_reg   <= dp_in[1];
            end
            2'b10: begin
                an       <= 4'b1101; // 点亮第 2 位
                data_reg <= data_in[11:8];
                dp_reg   <= dp_in[2];
            end
            2'b11: begin
                an       <= 4'b1110; // 点亮第 3 位
                data_reg <= data_in[15:12];
                dp_reg   <= dp_in[3];
            end
        endcase
    end
end

// 2. 组合逻辑：纯译码，随 data_reg 的变化立即同步变化，消除错位
always @(*) begin
    case(data_reg)
           // 数字 0-9
           4'h0: seg_data = 7'b0111111;  // 0
           4'h1: seg_data = 7'b0000110;  // 1
           4'h2: seg_data = 7'b1011011;  // 2
           4'h3: seg_data = 7'b1001111;  // 3
           4'h4: seg_data = 7'b1100110;  // 4
           4'h5: seg_data = 7'b1101101;  // 5
           4'h6: seg_data = 7'b1111101;  // 6
           4'h7: seg_data = 7'b0000111;  // 7
           4'h8: seg_data = 7'b1111111;  // 8
           4'h9: seg_data = 7'b1101111;  // 9
           
           // 字母 A-F
           4'hA: seg_data = 7'b1110111;  // A
           4'hB: seg_data = 7'b1111100;  // b
           4'hC: seg_data = 7'b0111001;  // C
           4'hD: seg_data = 7'b1011110;  // d
           4'hE: seg_data = 7'b1111001;  // E
           4'hF: seg_data = 7'b1110001;  // F
        default: seg_data = 7'b0000000; // 其他值全灭
    endcase
    seg = {dp_reg, seg_data}; // 拼接符号，同时锁存输出，保证时序稳定
end

endmodule
