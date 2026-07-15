`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 20:38:37
// Design Name: 
// Module Name: tb_max_comparator_3bit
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


module tb_max_comparator_3bit();

    reg  [2:0] a;
    reg  [2:0] b;
    reg  [2:0] c;
    wire [2:0] max_num;

    // 实例化被测的 3路比较器
    max_comparator_3bit uut (
        .a(a),
        .b(b),
        .c(c),
        .max_num(max_num)
    );

    initial begin
        // 初始化
        a = 3'd0; b = 3'd0; c = 3'd0; #10;
        
        // 测试情况 1：a 最大 (a=7, b=3, c=5) -> 输出应为 7
        a = 3'd7; b = 3'd3; c = 3'd5; #10;
        
        // 测试情况 2：b 最大 (a=2, b=6, c=4) -> 输出应为 6
        a = 3'd2; b = 3'd6; c = 3'd4; #10;
        
        // 测试情况 3：c 最大 (a=1, b=0, c=3) -> 输出应为 3
        a = 3'd1; b = 3'd0; c = 3'd3; #10;
        
        // 测试情况 4：有两个相同的最大值 (a=5, b=5, c=2) -> 输出应为 5
        a = 3'd5; b = 3'd5; c = 3'd2; #10;
        
        $finish;
    end

endmodule