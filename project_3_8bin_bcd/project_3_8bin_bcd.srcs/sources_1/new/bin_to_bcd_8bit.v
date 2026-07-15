`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/07/03 15:22:08
// Design Name: 
// Module Name: bin_to_bcd_8bit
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


module bin_to_bcd_8bit (
    input  wire [7:0] bin_in,    // 8位二进制输入 (0 ~ 255)
    output wire [3:0] bcd_hundreds, // 百位 BCD (最高到2)
    output wire [3:0] bcd_tens,     // 十位 BCD
    output wire [3:0] bcd_ones      // 个位 BCD
);

    // 声明中间连接线
    wire [3:0] c1, c2, c3, c4, c5, c6, c7;
    wire [3:0] r1, r2, r3, r4, r5, r6, r7;

    // 1. 前3位（bin_in[7:5]）移入时，数值不可能 >= 5，
    // 2. 第4位（bin_in[4]）移入个位，构成 4 比特。
    assign c1 = {1'b0, bin_in[7:5]};
    cmp_add3 u1 (.data_in(c1), .data_out(r1));

    // 3. 移入第5位（bin_in[3]），个位再次满 4 比特。
    assign c2 = {r1[2:0], bin_in[4]};
    cmp_add3 u2 (.data_in(c2), .data_out(r2));

    // 4. 移入第6位（bin_in[2]），个位再次满 4 比特。
    assign c3 = {r2[2:0], bin_in[3]};
    cmp_add3 u3 (.data_in(c3), .data_out(r3));

    assign c4 = {r3[2:0], bin_in[2]};          // 个位数据流
    assign c5 = {1'b0, r1[3], r2[3], r3[3]};  // 十位数据流（收集之前被挤出的最高位）
    cmp_add3 u4 (.data_in(c4), .data_out(r4));
    cmp_add3 u5 (.data_in(c5), .data_out(r5));

    // 6. 移入第7位（bin_in[1]），个位和十位继续接收前级输出
    assign c6 = {r4[2:0], bin_in[1]};
    assign c7 = {r5[2:0], r4[3]};
    cmp_add3 u6 (.data_in(c6), .data_out(r6));
    cmp_add3 u7 (.data_in(c7), .data_out(r7));

    // =================================================================
    // 最后输出：进行最后一次移位（移入最低位 bin_in[0]），此时不再需要判断，
    // 直接用导线把最终错位出来的信号绑定到输出引脚上
    // =================================================================
    
    // 百位接收十位盒子被挤出来的最高两位
    assign bcd_hundreds = {2'b00, r5[3], r7[3]};
    
    // 十位接收第7个盒子剩余的低3位，以及第6个盒子挤出来的最高位
    assign bcd_tens     = {r7[2:0], r6[3]};
    
    // 个位接收第6个盒子剩余的低3位，以及最后进来的最低位二进制
    assign bcd_ones     = {r6[2:0], bin_in[0]};

endmodule
