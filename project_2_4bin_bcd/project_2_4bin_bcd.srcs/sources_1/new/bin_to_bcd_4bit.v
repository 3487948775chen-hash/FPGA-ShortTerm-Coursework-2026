`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/03 14:52:09
// Design Name: 
// Module Name: bin_to_bcd_4bit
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


module bin_to_bcd_4bit (
    input  wire [3:0] bin_in,   // 4位二进制输入 (B3, B2, B1, B0)
    output wire [3:0] bcd_tens, // BCD 十位输出
    output wire [3:0] bcd_ones  // BCD 个位输出
);

    wire [3:0] mid_ones; // 移位3次后，送入"加3判断
    assign mid_ones = {1'b0, bin_in[3:1]}; 

    // 判断并修正
    // 如果这个值 >= 5，就把它加 3，否则保持原值
    wire [3:0] post_ones; // 修正之后的个位信号
    assign post_ones = (mid_ones >= 4'd5) ? (mid_ones + 4'd3) : mid_ones;

    // 十位接收被挤过去的最高位
    assign bcd_tens = {3'b000, post_ones[3]};
    
    // 个位接收剩余的低3位以及最后移入的 bin_in[0]
    assign bcd_ones = {post_ones[2:0], bin_in[0]};

endmodule
