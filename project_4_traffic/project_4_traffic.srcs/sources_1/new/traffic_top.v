`timescale 1ns / 1ps

module traffic_top(
    input  wire clk,
    input  wire reset,   
    output wire H_light_green,
    output wire H_light_yellow,
    output wire H_light_red,
    output wire V_light_green,  // 顶层引脚名称保持不变
    output wire V_light_yellow,
    output wire V_light_red,
    output wire [3:0] an,
    output wire [7:0] sseg,   
    output wire [7:0] counter
);
    
    wire clk_200;
    wire clk_1;
    clk_div U1(
        .clk_100M(clk),
        .reset(reset),
        .clk_200(clk_200),
        .clk_1(clk_1)
    );
    
    wire Start_timer_33;
    wire [7:0] counter_33;   
    counter U2(
        .clk_1(clk_1),
        .reset(reset),
        .Start_timer_33(Start_timer_33),
        .counter_33(counter_33)
    );
    
    wire [1:0] H_display_en;     
    wire [1:0] V_display_en;     // 电路连线：修正为底层匹配的 F_display_en
    wire [7:0] H_count;          // 修正位宽为 8位，与子模块保持完全一致
    wire [7:0] V_count;          // 修正位宽为 8位，与子模块保持完全一致
    
    // ==========================================================
    // 实例化核心控制器：将底层的 F_（支路）引脚接到顶层的 V_（垂直）引脚上
    // ==========================================================
    traffic U3(
        .clk_1(clk_1),
        .reset(reset),
        .counter_33(counter_33),
        .Start_timer_33(Start_timer_33),
        .H_display_en(H_display_en),
        .H_count(H_count),
        .V_display_en(V_display_en), // 修复报错：对应底层的 F_display_en
        .V_count(V_count),           // 修复报错：对应底层的 F_count
        .H_light_green(H_light_green),
        .H_light_yellow(H_light_yellow),
        .H_light_red(H_light_red),
        .V_light_green(V_light_green),   // 修复报错：底层的支路绿灯接顶层垂直绿灯
        .V_light_yellow(V_light_yellow), // 修复报错：底层的支路黄灯接顶层垂直黄灯
        .V_light_red(V_light_red)        // 修复报错：底层的支路红灯接顶层垂直红灯
    );
        
    wire [7:0] H_bcd;
    wire [7:0] V_bcd;
    
    // U4, U5, U6 调用的 bin2bcd 模块在下方第 3 板块已补充提供
    bin2bcd U4(
        .data_bin(H_count),
        .data_bcd(H_bcd)
    );  
            
    bin2bcd U5(
        .data_bin(V_count), // 修正为 F_count
        .data_bcd(V_bcd)
    );              
    
    bin2bcd U6(
        .data_bin(counter_33),
        .data_bcd(counter)
    );  
    
    display U7(
        .clk_200(clk_200),
        .hex3(H_bcd[7:4]),
        .hex2(H_bcd[3:0]),
        .hex1(V_bcd[7:4]),
        .hex0(V_bcd[3:0]), 
        .display_en({H_display_en, V_display_en}), // 修正为 F_display_en
        .an(an),
        .sseg(sseg)
    );                     
                      
endmodule