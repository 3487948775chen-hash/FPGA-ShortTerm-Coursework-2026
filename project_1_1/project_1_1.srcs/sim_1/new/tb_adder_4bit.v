`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 20:05:23
// Design Name: 
// Module Name: tb_adder_4bit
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

module tb_adder_4bit( );

//1.声明激励信号，对应加法器的输入
    reg [3:0] a;
    reg [3:0] b;
    reg cin;
 
//2.声明观测信号，对应加法器输出
    wire [3:0] sum;
    wire cout; 
    
 //3.实例化顶层加法器，接上测试   
 adder_4bit uut(
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
 );
 
 //4.测试过程
 initial begin
        a=4'b0000;b=4'b0000;cin=0;#10;
        
        a=4'd3;b=4'd5;cin=0;#10;
        
        a=4'd7;b=4'd2;cin=1;#10;
        
         $finish;
  end
        
endmodule
