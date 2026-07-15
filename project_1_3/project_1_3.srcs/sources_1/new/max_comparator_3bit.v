`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 20:37:41
// Design Name: 
// Module Name: max_comparator_3bit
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


module max_comparator_3bit(
    input  wire [2:0] a,        // 输入第一个 3比特数
    input  wire [2:0] b,        // 输入第二个 3比特数
    input  wire [2:0] c,        // 输入第三个 3比特数
    output reg  [2:0] max_num   // 输出其中最大的那个 3比特数
);

    // 组合逻辑，任何输入变化时立即执行
    always @(*) begin
        if (a >= b && a >= c) begin
            max_num = a;        // a 最大或者并列第一
        end
        else if (b >= a && b >= c) begin
            max_num = b;        // b 最大
        end
        else begin
            max_num = c;        // c 最大
        end
    end

endmodule
