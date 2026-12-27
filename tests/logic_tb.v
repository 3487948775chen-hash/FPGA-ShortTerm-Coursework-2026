`timescale 1ns / 1ps

module logic_tb;
    reg [8:0] inputs;
    wire [4:0] sum;
    wire [7:0] decoded, bcd4;
    wire [11:0] bcd8;
    wire [2:0] biggest;
    wire [2:0] a = inputs[8:6], b = inputs[5:3], c = inputs[2:0];
    integer i, expected;
    adder_4bit add(inputs[8:5], inputs[4:1], inputs[0], sum[3:0], sum[4]);
    decoder_38 decode(c, decoded);
    max_comparator_3bit compare(a, b, c, biggest);
    bin_to_bcd_4bit small_bcd(inputs[3:0], bcd4[7:4], bcd4[3:0]);
    bin_to_bcd_8bit large_bcd(inputs[7:0], bcd8[11:8], bcd8[7:4], bcd8[3:0]);

    initial begin
        for (i = 0; i < 512; i = i + 1) begin
            inputs = i;
            #1;
            expected = (i >> 5) + ((i >> 1) & 15) + (i & 1);
            if (sum !== expected) $fatal(1, "adder vector %d", i);
            expected = a > b ? a : b;
            if (c > expected) expected = c;
            if (biggest !== expected) $fatal(1, "comparator vector %d", i);
            if (decoded !== ~(8'b1 << c)) $fatal(1, "decoder input %d", c);
            expected = ((i % 16) / 10) * 16 + ((i % 16) % 10);
            if (bcd4 !== expected) $fatal(1, "BCD4 vector %d", i);
            expected = ((i % 256) / 100) * 256 + (((i % 256) / 10) % 10) * 16 + ((i % 256) % 10);
            if (bcd8 !== expected) $fatal(1, "BCD8 vector %d", i);
        end
        $display("PASS  Logic         512 adder, 512 max, 8 decoder, 16 + 256 BCD inputs");
        $finish;
    end
endmodule
