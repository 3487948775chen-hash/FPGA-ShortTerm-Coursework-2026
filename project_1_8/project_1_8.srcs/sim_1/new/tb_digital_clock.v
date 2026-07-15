`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/30 17:11:20
// Design Name: 
// Module Name: tb_digital_clock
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

module tb_digital_clock;

    // 1. 声明连接到被测模块 (DUT) 的输入输出信号
    reg        clk;
    reg        rst_n;
    
    wire [7:0] dig_out;
    wire [3:0] dig_cs;
    wire [3:0] dig_a;
    wire [3:0] dig_b;

    // 2. 例化被测模块 (Design Under Test, DUT)
    digital_clock uut (
        .clk(clk),
        .rst_n(rst_n),
        .dig_out(dig_out),
        .dig_cs(dig_cs),
        .dig_a(dig_a),
        .dig_b(dig_b)
    );

    // 3. 产生 50MHz 时钟信号 (周期为 20ns)
    initial begin
        clk = 1'b0;
        forever #10 clk = ~clk; // 每隔 10ns 翻转一次，周期为 20ns
    end

    // 4. 施加测试激励 (Reset 和运行仿真)
    initial begin
        // 初始化信号
        rst_n = 1'b0; // 开始时处于复位状态
        
        // 等待 100ns 后释放复位
        #100;
        rst_n = 1'b1;
        
        // 打印提示信息
        $display("秒表仿真开始，复位已释放。");

        // 让仿真运行一段时间
        // 注意：由于标准代码中 1 秒需要 50,000,000 个时钟周期，
        // 真实仿真到 1 秒需要运行 1,000,000,000 ns (即 1000 ms)。
        // 如果要在仿真中快速看到秒、分、时的递增，建议在设计代码中临时将 49_999_999 改小（如改为 49）。
        
        #500000; // 运行 500us，用于观察 4位动态数码管扫描（每 1ms 扫描完一个周期）
        
        // 结束仿真提示
        $display("仿真结束。");
        $stop; // 暂停仿真，方便在波形图窗口查看信号
    end

    // 5. 监视信号变化 (可选：在控制台实时打印秒数变化)
    // 只有当你在设计代码中缩小了分频系数，这里的秒数打印才会在短时间内跳变
    always @(dig_a or dig_b) begin
        $display("当前显示秒数 (BCD码) -> 十位: %d, 个位: %d", dig_b, dig_a);
    end

endmodule
