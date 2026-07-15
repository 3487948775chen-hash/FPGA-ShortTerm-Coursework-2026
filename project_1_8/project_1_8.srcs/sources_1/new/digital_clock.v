`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/06/30 16:37:04
// Design Name: 
// Module Name: digital_clock
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 完全移除了 *, /, % 运算符，采用纯电路级联计数器实现 BCD 拆分
// 
// Dependencies: 
// 
// Revision:
// Revision 0.02 - Optimized for pure circuit logic (No Div/Mod)
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module digital_clock (
    input  wire        clk,          // 50MHz 系统时钟 (对应管脚 W19)
    input  wire        rst_n,        // 复位信号，低电平有效
    
    // 4位动态数码管（显示 小时:分钟）
    output reg  [7:0] dig_out,      // 段选信号 Digitron_Out_0 到 Out_7
    output reg  [3:0] dig_cs,       // 片选信号 DigitronCS_Out_0 到 CS_Out_3
    
    // 2位自带译码静态数码管（显示 秒）
    output wire [3:0] dig_a,        // 右边秒个位 Digitron_A_0 到 A_3
    output wire [3:0] dig_b         // 左边秒十位 Digitron_B_0 到 B_3
);

    //---------------------------------------------------------
    // 1. 时钟分频与时间计数逻辑 (拆分为独立的个位与十位寄存器)
    //---------------------------------------------------------
    reg [25:0] clk_cnt;
    reg        sec_pulse;           // 1秒脉冲信号
    
    // 将时、分、秒直接拆开为独立的 BCD 计数寄存器，不再需要使用 / 和 %
    reg [3:0]  sec_one;             // 秒个位 (0-9)
    reg [3:0]  sec_ten;             // 秒十位 (0-5)
    reg [3:0]  min_one;             // 分个位 (0-9)
    reg [3:0]  min_ten;             // 分十位 (0-5)
    reg [3:0]  hour_one;            // 时个位 (0-9)
    reg [3:0]  hour_ten;            // 时十位 (0-2)

    // 50MHz分频产生1秒脉冲
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            clk_cnt   <= 26'd0;
            sec_pulse <= 1'b0;
        end else if (clk_cnt == 26'd49_999_999) begin
            clk_cnt   <= 26'd0;
            sec_pulse <= 1'b1;
        end else begin
            clk_cnt   <= clk_cnt + 1'b1;
            sec_pulse <= 1'b0;
        end
    end

    // 级联数字逻辑计数器：仅使用加法和比较器完成 23:59:59 的循环处理
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sec_one  <= 4'd0;
            sec_ten  <= 4'd0;
            min_one  <= 4'd0;
            min_ten  <= 4'd0;
            hour_one <= 4'd0;
            hour_ten <= 4'd0;
        end else if (sec_pulse) begin
            // 秒个位计数逻辑
            if (sec_one == 4'd9) begin
                sec_one <= 4'd0;
                // 秒十位计数逻辑
                if (sec_ten == 4'd5) begin
                    sec_ten <= 4'd0;
                    // 分个位计数逻辑
                    if (min_one == 4'd9) begin
                        min_one <= 4'd0;
                        // 分十位计数逻辑
                        if (min_ten == 4'd5) begin
                            min_ten <= 4'd0;
                            // 小时计数逻辑 
                            if (hour_ten == 4'd2 && hour_one == 4'd3) begin
                                hour_one <= 4'd0;
                                hour_ten <= 4'd0;
                            end else if (hour_one == 4'd9) begin
                                hour_one <= 4'd0;
                                hour_ten <= hour_ten + 1'b1;
                            end else begin
                                hour_one <= hour_one + 1'b1;
                            end
                        end else begin
                            min_ten <= min_ten + 1'b1;
                        end
                    end else begin
                        min_one <= min_one + 1'b1;
                    end
                end else begin
                    sec_ten <= sec_ten + 1'b1;
                end
            end else begin
                sec_one <= sec_one + 1'b1;
            end
        end
    end

    //---------------------------------------------------------
    // 2. 静态数码管直接驱动（秒）
    //---------------------------------------------------------
    assign dig_a = sec_one;  // 秒的个位
    assign dig_b = sec_ten;  // 秒的十位


    //---------------------------------------------------------
    // 3. 动态数码管驱动逻辑（小时与分钟：动态扫描）
    //---------------------------------------------------------
    // 产生动态扫描时钟（约 1ms 切换一次，50,000个周期）
    reg [15:0] scan_cnt;
    reg [1:0]  scan_sel;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            scan_cnt <= 16'd0;
            scan_sel <= 2'b00;
        end else if (scan_cnt == 16'd49_999) begin
            scan_cnt <= 16'd0;
            scan_sel <= scan_sel + 1'b1;
        end else begin
            scan_cnt <= scan_cnt + 1'b1;
        end
    end

    // 共阴数码管段码表 (高电平点亮，不变)
    function [7:0] seg_decoder(input [3:0] num);
        case (num)
            4'd0: seg_decoder = 8'b0011_1111; // 0
            4'd1: seg_decoder = 8'b0000_0110; // 1
            4'd2: seg_decoder = 8'b0101_1011; // 2
            4'd3: seg_decoder = 8'b0100_1111; // 3
            4'd4: seg_decoder = 8'b0110_0110; // 4
            4'd5: seg_decoder = 8'b0110_1101; // 5
            4'd6: seg_decoder = 8'b0111_1101; // 6
            4'd7: seg_decoder = 8'b0000_0111; // 7
            4'd8: seg_decoder = 8'b0111_1111; // 8
            4'd9: seg_decoder = 8'b0110_1111; // 9
            default: seg_decoder = 8'b0000_0000;
        endcase
    endfunction

    // 动态扫描切换与片选控制 (已根据你的硬件实测顺序从右往左镜像适配完毕)
    always @(*) begin
        case(scan_sel)
            2'b00: begin
                dig_cs  = 4'b1110;       // 对应【最左边】第 1 个数码管
                dig_out = seg_decoder(hour_ten);  // 显示：小时的十位
            end
            
            2'b01: begin
                dig_cs  = 4'b1101;       // 对应【左起】第 2 个数码管
                // 显示：小时的个位，并利用位或点亮中间作为冒号隔离的小数点
                dig_out = seg_decoder(hour_one) | 8'b1000_0000; 
            end
            
            2'b10: begin
                dig_cs  = 4'b1011;       // 对应【左起】第 3 个数码管
                dig_out = seg_decoder(min_ten);   // 显示：分钟的十位
            end
            
            2'b11: begin
                dig_cs  = 4'b0111;       // 对应【最右边】第 4 个数码管
                dig_out = seg_decoder(min_one);   // 显示：分钟的个位
            end
            
            default: begin
                dig_cs  = 4'b1111;       // 全灭保护
                dig_out = 8'b0000_0000;
            end
        endcase
    end

endmodule