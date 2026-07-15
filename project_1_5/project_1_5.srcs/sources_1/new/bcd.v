`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 19:59:20
// Design Name: 
// Module Name: bcd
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


module bcd (
    input  [3:0]  bin_in,    // 4位二进制输入 (0-15)
    output [7:0] bcd_out   // BCD输出
);

assign bcd_out[7:4] = (bin_in >= 10) ? 4'd1 : 4'd0;
assign bcd_out[3:0] = (bin_in >= 10) ? (bin_in - 4'd10) : bin_in;

endmodule
