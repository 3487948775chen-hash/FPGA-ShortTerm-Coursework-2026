`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/05/13 08:36:03
// Design Name: 
// Module Name: traffic_tb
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


module traffic_tb ( );
    reg clk_1;
    reg reset;
    reg [7:0] counter_33;
    wire Start_timer_33;
    wire[1:0] H_display_en;
    wire[7:0] H_count;
    wire[1:0] V_display_en;
    wire[7:0] V_count;
    wire H_light_green;
    wire H_light_yellow;
    wire H_light_red;
    wire V_light_green;
    wire V_light_yellow;
wire V_light_red;

/*****************begin********************/
// 调用traffic模块
traffic u_traffic(
    .clk_1(clk_1),
    .reset(reset),
    .counter_33(counter_33),
    .Start_timer_33(Start_timer_33),
    .H_display_en(H_display_en),
    .H_count(H_count),
    .V_display_en(V_display_en),
    .V_count(V_count),
    .H_light_green(H_light_green),
    .H_light_yellow(H_light_yellow),
    .H_light_red(H_light_red),
    .V_light_green(V_light_green),
    .V_light_yellow(V_light_yellow),
    .V_light_red(V_light_red)
);

parameter PERIOD = 2;

initial 
begin
clk_1 = 1; reset = 1;counter_33 = 0;
#2 reset = 0;counter_33 = 32;
#2 reset = 1;
end 

// 补充下面这句语句，生成占空比50%的clk_1时钟波形
   always #(PERIOD/2) clk_1 = ~clk_1;

//生成倒计时33的计数激励
    always@(posedge clk_1, negedge reset)
        if(!reset)
            counter_33 <= 8'd32;
        else if(Start_timer_33)
            counter_33 <= 8'd32;
        else
            counter_33 <= counter_33 - 1'b1;             
endmodule
