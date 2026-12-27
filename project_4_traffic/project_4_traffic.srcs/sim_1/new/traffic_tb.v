`timescale 1ns / 1ps

module tb_traffic_top;
    localparam integer HZ = 600; // 3 input edges per scan, 200 scans per model second
    reg clk = 0, reset = 1;
    wire [5:0] lamps;
    wire [3:0] an;
    wire [7:0] sseg, counter;
    traffic_top #(.CLK_HZ(HZ)) dut(clk, reset, lamps[5], lamps[4], lamps[3],
        lamps[2], lamps[1], lamps[0], an, sseg, counter);
    always #5 clk = ~clk;

    integer edge_no, elapsed, left, phase, current, horizontal, vertical;
    reg [5:0] expected;
    reg [3:0] mask, select_digit;
    function [7:0] bcd;
        input integer n;
        bcd = (n / 10) * 16 + n % 10;
    endfunction

    initial begin
        if ($test$plusargs("waves")) begin
            $dumpfile("build/traffic.vcd");
            $dumpvars(1, tb_traffic_top);
            $dumpvars(1, dut);
        end
        #1 reset = 0;
        @(negedge clk) reset = 1;
        repeat (2) @(negedge clk);
        for (edge_no = 0; edge_no <= 132 * HZ; edge_no = edge_no + 1) begin
            elapsed = edge_no / HZ;
            left = 33 - elapsed % 33;
            phase = (elapsed / 33) % 2;
            current = left > 3 ? left - 3 : left;
            horizontal = phase ? left : current;
            vertical = phase ? current : left;
            expected = phase ? (left > 3 ? 6'b001100 : 6'b001010)
                             : (left > 3 ? 6'b100001 : 6'b010001);
            mask = {(horizontal > 15 ? 2'b11 : 2'b00), (vertical > 15 ? 2'b11 : 2'b00)};
            select_digit = ~(4'b0001 << ((edge_no / 3) % 4));
            if (lamps !== expected || counter !== bcd(left))
                $fatal(1, "edge %d lights %b counter %h", edge_no, lamps, counter);
            if (dut.H_bcd !== bcd(horizontal) || dut.V_bcd !== bcd(vertical))
                $fatal(1, "display BCD at edge %d", edge_no);
            if (an !== (select_digit | mask) || ^sseg === 1'bx)
                $fatal(1, "display scan at edge %d", edge_no);
            @(negedge clk);
        end
        repeat (35 * HZ) @(negedge clk);
        #1 reset = 0;
        #1;
        if (lamps !== 6'b100001 || counter !== 8'h33 || an !== 4'hf)
            $fatal(1, "asynchronous restart");
        $display("PASS  Fixed cycle   132 model seconds, BCD, scan masks, asynchronous reset");
        $finish;
    end
endmodule
