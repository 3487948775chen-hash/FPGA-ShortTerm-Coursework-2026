`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/30 17:39:41
// Design Name: 
// Module Name: top_seg7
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


`timescale 1ns / 1ps

module top_seg7(
    input        clk,      // 系统时钟，100MHz (硬木开发板引脚 H4)
    input        rst_n,    // 复位信号，低有效 (建议用 SW0 或其他形式复位)
    input  [7:0] sw,       // 8个拨码开关：sw[7:4]为A，sw[3:0]为B
    input        key_sign, // 核心修改：用按键控制加减切换 (如 KEY0)
    output [3:0] an,       // 数码管位选 (不带译码数码管的 DigitronCS_Out)
    output [7:0] seg      // 数码管段选 (不带译码数码管的 Digitron_Out)
);

// 参数定义
parameter DIVISOR = 100000;  

// 内部信号
wire        clk_scan;
reg  [3:0]  dp_in;
wire [15:0] data_in;
reg  [4:0]  result;    // 4位加减法最大值为15+15=30，需要5位宽以防溢出
wire [7:0]  bcd_out;   // 2位 BCD 码（十位和个位，4位*2=8位）
wire        key_pulse; // 消抖后的按键脉冲
reg         sign;      // 加减控制寄存器：1为加法，0为减法

// ==========================================
// 1. 例化按键消抖模块 (用于控制加减切换)
// ==========================================
key_debounce u_key_debounce (
    .clk       (clk),
    .rst_n     (rst_n),
    .key_in    (key_sign), // 硬件按键输入
    .key_pulse (key_pulse) // 消抖后的单周期高脉冲
);

// 按键按下一次，号反转一次 (默认1:加法，按下变为0:减法)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        sign <= 1'b1; // 默认相加
    else if (key_pulse)
        sign <= ~sign; // 按键触发时取反
end

// ==========================================
// 2. 例化时钟分频
// ==========================================
clk #(.DIVISOR(DIVISOR)) u_clk (
    .clk     (clk),
    .rst_n   (rst_n),
    .clk_out (clk_scan)
);

// ==========================================
// 3. 例化 BCD 转换模块 (注意: 此时 result 变为 5 位)
// ==========================================
// 请确保你的 bcd 模块能够支持 5 位二进制输入并转换为 8 位 BCD 码（显示0~30）
bcd u_bcd (
    .bin_in  (result), 
    .bcd_out (bcd_out)  // 输出 8 位，高4位是十位，低4位是个位
);

// ==========================================
// 4. 4位结果计算 (加入大/小判断及负数处理)
// ==========================================
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        result <= 5'b0;
        dp_in  <= 4'b0000;
    end else begin
        // 情况一：当前是减法 且 A < B (出现负数)
        if (~sign && (sw[7:4] < sw[3:0])) begin  
            dp_in  <= 4'b1111;              // 负号或特殊指示灯亮
            result <= sw[3:0] - sw[7:4];    // 用大数减小数，算出绝对值
        end 
        // 情况二：正常加法，或者减法时 A >= B
        else begin
            dp_in  <= 4'b0000;
            result <= sign ? (sw[7:4] + sw[3:0]) : (sw[7:4] - sw[3:0]);
        end
    end
end

// ==========================================
// 5. 数据拼接与数码管实例化
// ==========================================
// 将 8 位 BCD 码拼接到 16 位数码管输入中（前两个数码管全灭显示0，后两个显示结果）
assign data_in = {8'b0, bcd_out};

seg7 u_seg7 (
    .clk     (clk_scan),
    .rst_n   (rst_n),
    .dp_in   (dp_in),
    .data_in (data_in),
    .an      (an),
    .seg     (seg)
);

endmodule
