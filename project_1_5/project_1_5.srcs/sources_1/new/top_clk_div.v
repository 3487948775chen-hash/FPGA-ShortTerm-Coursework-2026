`timescale 1ns / 1ps

module top_seg7_tb(
    input        clk,      // 系统时钟，100MHz
    input        rst_n,    // 复位信号，低有效
    input  [5:0] sw,       // 输入数据
    input        sign,     // 默认相加
    output [3:0] an,       // 数码管位选
    output [7:0] seg       // 数码管段选(含小数点)
);

// 参数定义
parameter DIVISOR = 100000;  

// 内部信号
wire        clk_scan;
reg  [3:0]  dp_in;
wire [15:0] data_in;
reg  [3:0]  result;
wire [7:0]  bcd_out;       

// 例化时钟分频
clk_div #(.DIVISOR(DIVISOR)) u_clk_div (
    .clk     (clk),
    .rst_n   (rst_n),
    .clk_out (clk_scan)
);

// 例化数码管驱动
seg7 u_seg7 (
    .clk     (clk_scan),
    .rst_n   (rst_n),
    .dp_in   (dp_in),
    .data_in (data_in),
    .an      (an),
    .seg     (seg)
);

// 例化 BCD 转换模块
bcd u_bcd (
    .bin_in  (result),
    .bcd_out (bcd_out)
);

//结果计算
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        result <= 4'b0;
        dp_in  <= 4'b0000;
    end else begin
        if (~sign && (sw[5:3] < sw[2:0])) begin  
            dp_in  <= 4'b1111;                   
            result <= sw[2:0] - sw[5:3];        
        end else begin
            dp_in  <= 4'b0000;
            result <= sign ? (sw[5:3] + sw[2:0]) : (sw[5:3] - sw[2:0]);
        end
    end
end

// 数据拼接
assign data_in = {8'b0, bcd_out};

endmodule