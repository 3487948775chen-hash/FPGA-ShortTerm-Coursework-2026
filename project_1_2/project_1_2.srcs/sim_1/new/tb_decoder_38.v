`timescale 1ns / 1ps

module tb_decoder_38();

    reg  [2:0] in;
    wire [7:0] out;

    // 实例化被测 3-8 译码器
    decoder_38 uut (
        .in(in),
        .out(out)
    );

    initial begin
        // 每隔 10ns 递增一次输入值
        in = 3'd0; #10;
        in = 3'd1; #10;
        in = 3'd2; #10;
        in = 3'd3; #10;
        in = 3'd4; #10;
        in = 3'd5; #10;
        in = 3'd6; #10;
        in = 3'd7; #10;
        
        $finish;
    end

endmodule