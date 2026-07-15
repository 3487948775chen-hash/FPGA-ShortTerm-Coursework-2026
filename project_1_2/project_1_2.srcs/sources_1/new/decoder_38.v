`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/29 20:26:45
// Design Name: 
// Module Name: decoder_38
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


module decoder_38(
        input  wire [2:0] in,   // 3比特二进制输入 (in[2], in[1], in[0])
       output reg  [7:0] out   // 8比特二进制输出 (低电平有效)
    );
    
    always @(*)begin
        case(in)
                    3'b000: out = 8'b1111_1110;
                    3'b001: out = 8'b1111_1101;
                    3'b010: out = 8'b1111_1011;
                    3'b011: out = 8'b1111_0111;
                    3'b100: out = 8'b1110_1111;
                    3'b101: out = 8'b1101_1111;
                    3'b110: out = 8'b1011_1111;
                    3'b111: out = 8'b0111_1111;
                    default: out = 8'b1111_1111;
           endcase
  end
        
endmodule
