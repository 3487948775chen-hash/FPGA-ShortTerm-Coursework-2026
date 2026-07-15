`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/05/13 08:44:51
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


module clk_div(
    input clk_100M,
    input reset,
    output clk_200,
    output clk_1
);

reg[15:0] cnt_2khz;
reg[7:0]  cnt_200hz;
reg[7:0]  cnt_1hz; 

reg clk_2k;
reg clk_200_reg;
reg clk_1_reg;

// ----------------------
// 100MHz → 2kHz  
// ----------------------
always @(posedge clk_100M, negedge reset)
begin
    if(!reset)
    begin
        cnt_2khz <= 1'b0;
        clk_2k   <= 1'b0; 
    end
    else
    begin
        if(cnt_2khz == 2)  // 原值为24999 ，即16'h61A7
        begin
            clk_2k <= ~clk_2k;
            cnt_2khz <= 0;
        end
        else
            cnt_2khz <= cnt_2khz + 1;  
    end 
end

// ----------------------
// 2kHz → 200Hz  
// ----------------------
always@(posedge clk_2k, negedge reset)
begin
    if(!reset)
    begin
        cnt_200hz <= 1'b0;
        clk_200_reg <= 1'b0;
    end
    else
    begin
        if(cnt_200hz == 2)  // 原值为4
        begin
            clk_200_reg <= ~clk_200_reg;
            cnt_200hz <= 0;
        end           
        else
            cnt_200hz <= cnt_200hz + 1;
    end
end

// ----------------------
// 200Hz → 1Hz 
// ----------------------
always@(posedge clk_200_reg, negedge reset)
begin
    if(!reset)
    begin
        cnt_1hz <= 1'b0;
        clk_1_reg <= 1'b0; 
    end
    else
    begin
        if(cnt_1hz == 2) //原值为99
        begin
            clk_1_reg <= ~clk_1_reg;
            cnt_1hz <= 0;
        end
        else
            cnt_1hz <= cnt_1hz + 1; 
    end 
end

assign clk_200 = clk_200_reg;
assign clk_1   = clk_1_reg;

endmodule
