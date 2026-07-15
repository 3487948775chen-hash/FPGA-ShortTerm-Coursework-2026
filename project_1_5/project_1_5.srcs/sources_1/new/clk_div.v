`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 19:31:26
// Design Name: 
// Module Name: clk_div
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


module clk_div #(
    parameter DIVISOR = 50000
)(
    input  clk,
    input  rst_n,
    output reg clk_out
);
// 手动计算计数器位宽，替代 $clog2
// 使用 function 来计算需要的位宽
function integer clog2_function(input integer value);
    integer result;
    begin
        result = 0;
        value = value - 1;
        while (value > 0) begin
            result = result + 1;
            value = value >> 1;
        end
        clog2_function = result;
    end
endfunction


localparam HALF_DIV = DIVISOR / 2;
localparam CNT_W = clog2_function(HALF_DIV);

reg [CNT_W-1:0] cnt;

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        cnt <= 0;
        clk_out <= 0;
    end
    else if(cnt == HALF_DIV-1)
    begin
        cnt <= 0;
        clk_out <= ~clk_out;
    end
    else
        cnt <= cnt + 1'b1;
end

endmodule
