`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 19:58:49
// Design Name: 
// Module Name: full_adder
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


module full_adder(
     input wire a,
     input wire b,
     input wire cin,
     output wire sum,
     output wire cout    
    );
   //ÇósumºÍcout
   assign sum = a^b^cin;
   assign cout = ((a&b)|((a^b)&cin));
  
endmodule