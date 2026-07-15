`timescale 1ns / 1ps

module tb_traffic_top;

    // 1. 声明输入信号 (reg类型，用于在initial块中赋值)
    reg clk;
    reg reset;

    // 2. 声明输出信号 (wire类型，用于接收模块输出)
    wire H_light_green;
    wire H_light_yellow;
    wire H_light_red;
    wire V_light_green;
    wire V_light_yellow;
    wire V_light_red;
    wire [3:0] an;
    wire [7:0] sseg;
    wire [7:0] counter;

    // 3. 实例化被测模块 (UUT - Unit Under Test)
    traffic_top uut (
        .clk(clk),
        .reset(reset),
        .H_light_green(H_light_green),
        .H_light_yellow(H_light_yellow),
        .H_light_red(H_light_red),
        .V_light_green(V_light_green),
        .V_light_yellow(V_light_yellow),
        .V_light_red(V_light_red),
        .an(an),
        .sseg(sseg),
        .counter(counter)
    );

    // 4. 生成系统时钟：100MHz (周期为 10ns)
    always #5 clk = ~clk;

    // 5. 编写测试激励
    initial begin
            clk = 0;
            reset = 0; 
            #100;
            reset = 1;
    
            // 让它跑 100,000 ns 
            #100_000; 
            $finish;
        end

endmodule