`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 20:00:06
// Design Name: 
// Module Name: adder_4bit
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


module adder_4bit(
     input wire [3:0]a,
     input wire [3:0]b,
     input wire cin,
     output wire [3:0]sum,
     output wire cout   
    );
    
    //三条内部连线
    wire c0,c1,c2;
  
  //实例化全加器  
   full_adder fa0(
         .a(a[0]),
         .b(b[0]),
         .cin(cin),
         .sum(sum[0]),
         .cout(c0)
 );
 
  full_adder fa1(
         .a(a[1]),
         .b(b[1]),
         .cin(c0),
         .sum(sum[1]),
         .cout(c1)
 );
 
 full_adder fa2(
          .a(a[2]),
          .b(b[2]),
          .cin(c1),
          .sum(sum[2]),
          .cout(c2)
  );
  
  full_adder fa3(
           .a(a[3]),
           .b(b[3]),
           .cin(c2),
           .sum(sum[3]),
           .cout(cout)
   ); 
endmodule
