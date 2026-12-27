`timescale 1ns / 1ps

module traffic_tb;
    reg clk = 0, reset = 1, request = 0;
    wire reload, yellow;
    wire [7:0] remaining, h, f;
    wire [1:0] hen, fen;
    wire [5:0] lamps;
    integer i;
    counter timer(clk, reset, reload, yellow, remaining);
    traffic controller(clk, reset, request, remaining, reload, yellow,
        hen, fen, h, f, lamps[5], lamps[4], lamps[3], lamps[2], lamps[1], lamps[0]);

    task tick;
        input [5:0] expected;
        input integer seconds;
        begin
            #5 clk = 1;
            #5 clk = 0;
            if (lamps !== expected || remaining !== seconds)
                $fatal(1, "request lights %b count %d, expected %b %d", lamps, remaining, expected, seconds);
        end
    endtask

    initial begin
        #1 reset = 0;
        #2 reset = 1;
        repeat (300) tick(6'b100001, 33);
        if ({hen, fen} !== 4'b1111) $fatal(1, "idle display");
        request = 1;
        for (i = 33; i >= 4; i = i - 1) begin
            tick(6'b100001, i);
            if (h !== i - 3 || hen !== 0) $fatal(1, "main countdown");
        end
        for (i = 3; i >= 1; i = i - 1) tick(6'b010001, i);
        tick(6'b001100, 33);
        if (f !== 30 || fen !== 0) $fatal(1, "side countdown");
        request = 0;
        for (i = 3; i >= 1; i = i - 1) tick(6'b001010, i);
        tick(6'b100001, 33);

        request = 1;
        for (i = 33; i >= 4; i = i - 1) tick(6'b100001, i);
        for (i = 3; i >= 1; i = i - 1) tick(6'b010001, i);
        for (i = 33; i >= 4; i = i - 1) tick(6'b001100, i);
        for (i = 3; i >= 1; i = i - 1) tick(6'b001010, i);
        tick(6'b100001, 33);
        $display("PASS  Request FSM   300 idle ticks, early release, full side-street cycle");
        $finish;
    end
endmodule
