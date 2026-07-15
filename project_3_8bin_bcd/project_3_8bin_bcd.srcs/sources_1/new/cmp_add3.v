`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/03 15:20:00
// Design Name: 
// Module Name: cmp_add3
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


// 4位加3判断
module cmp_add3 (
    input  wire [3:0] data_in,
    output wire [3:0] data_out
);
    // 如果输入大于等于5，则输出加3，否则原样输出
    assign data_out = (data_in >= 4'd5) ? (data_in + 4'd3) : data_in;
endmodule