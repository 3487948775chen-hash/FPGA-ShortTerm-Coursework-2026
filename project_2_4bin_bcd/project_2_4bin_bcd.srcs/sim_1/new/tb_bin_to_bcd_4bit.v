`timescale 1ns / 1ps

module tb_bin_to_bcd_4bit;
    reg [3:0] bin_in;
    wire [3:0] bcd_tens;
    wire [3:0] bcd_ones;

    // 实例化被测设计 (DUT)
    bin_to_bcd_4bit uut (
        .bin_in(bin_in),
        .bcd_tens(bcd_tens),
        .bcd_ones(bcd_ones)
    );

    initial begin
        // 测试全部 4位可能的情况 (0 到 15)
        bin_in = 4'd0;   #10;
        bin_in = 4'd1;   #10;
        bin_in = 4'd2;   #10;
        bin_in = 4'd3;   #10;
        bin_in = 4'd4;   #10;
        bin_in = 4'd5;   #10;
        bin_in = 4'd6;   #10;
        bin_in = 4'd7;   #10;
        bin_in = 4'd8;   #10;
        bin_in = 4'd9;   #10;
        bin_in = 4'd10;   #10;
        bin_in = 4'd11;   #10;
        bin_in = 4'd12;   #10;
        bin_in = 4'd13;   #10;
        bin_in = 4'd14;   #10;
        bin_in = 4'd15;   #10;
        
        
        
        $finish;
    end
endmodule
