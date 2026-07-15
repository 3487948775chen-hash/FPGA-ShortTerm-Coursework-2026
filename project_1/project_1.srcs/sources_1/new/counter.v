`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/05/13 08:54:58
// Design Name: 
// Module Name: counter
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


module counter(
    input clk_1,
    input reset,
    input Start_timer_33,
    output reg [7:0] counter_33
);

always @(posedge clk_1, negedge reset)
begin
    if(!reset)
        counter_33 <= 8'd32;      // 复位赋初值32
    else if(Start_timer_33)
        counter_33 <= 8'd32;      // 启动信号重载32
    else
        counter_33 <= counter_33 - 1'd1;  // 正常减1计数
end

endmodule
