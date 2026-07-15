`timescale 1ns / 1ps // 定义仿真时间单位为 1ns，精度为 1ps

module tb_bin_to_bcd_8bit;

    // ==========================================================
    // 1. 声明连接线
    // 激励信号用 reg 型（因为要在 initial 块中赋值驱动）
    // 观测输出用 wire 型
    // ==========================================================
    reg  [7:0] tb_bin_in;
    wire [3:0] tb_hundreds;
    wire [3:0] tb_tens;
    wire [3:0] tb_ones;

    // ==========================================================
    // 2. 实例化被测设计 (DUT - Device Under Test)
    // 把测试平台的信号和写好的 8位转换电路引脚按名字连起来
    // ==========================================================
    bin_to_bcd_8bit uut (
        .bin_in(tb_bin_in),
        .bcd_hundreds(tb_hundreds),
        .bcd_tens(tb_tens),
        .bcd_ones(tb_ones)
    );

    // ==========================================================
    // 3. 产生测试激励流（纯组合逻辑不需要时钟，直接延时赋值即可）
    // ==========================================================
    initial begin
        // 打印提示信息抬头
        $display("============================================");
        $display("   开始测试 8位二进制转 BCD 码电路            ");
        $display("============================================");
        
        // --- 测试用例 1: 最小值 0 ---
        tb_bin_in = 8'd0; 
        #10; // 等待 10ns 让组合逻辑信号稳定
        $display("输入 BIN: %d | 输出 BCD: %b_%b_%b (期望值: 0_0_0)", tb_bin_in, tb_hundreds, tb_tens, tb_ones);

        // --- 测试用例 2: 个位边界值 9 ---
        tb_bin_in = 8'd9; 
        #10;
        $display("输入 BIN: %d | 输出 BCD: %b_%b_%b (期望值: 0_0_1001)", tb_bin_in, tb_hundreds, tb_tens, tb_ones);

        // --- 测试用例 3: 进位到十值 10 ---
        tb_bin_in = 8'd10; 
        #10;
        $display("输入 BIN: %d | 输出 BCD: %b_%b_%b (期望值: 0_0001_0000)", tb_bin_in, tb_hundreds, tb_tens, tb_ones);

        // --- 测试用例 4: 两位数最大值 99 ---
        tb_bin_in = 8'd99; 
        #10;
        $display("输入 BIN: %d | 输出 BCD: %b_%b_%b (期望值: 0_1001_1001)", tb_bin_in, tb_hundreds, tb_tens, tb_ones);

        // --- 测试用例 5: 进位到百值 100 ---
        tb_bin_in = 8'd100; 
        #10;
        $display("输入 BIN: %d | 输出 BCD: %b_%b_%b (期望值: 0001_0000_0000)", tb_bin_in, tb_hundreds, tb_tens, tb_ones);

        // --- 测试用例 6: 普通随机值 141 ---
        tb_bin_in = 8'd141; 
        #10;
        $display("输入 BIN: %d| 输出 BCD: %b_%b_%b (期望值: 0001_0100_0001)", tb_bin_in, tb_hundreds, tb_tens, tb_ones);

        // --- 测试用例 7: 8位最大值 255 ---
        tb_bin_in = 8'd255; 
        #10;
        $display("输入 BIN: %d| 输出 BCD: %b_%b_%b (期望值: 0010_0101_0101)", tb_bin_in, tb_hundreds, tb_tens, tb_ones);

        // 结束仿真
        $display("============================================");
        $display("   测试结束                                 ");
        $display("============================================");
        $finish;
    end

endmodule
