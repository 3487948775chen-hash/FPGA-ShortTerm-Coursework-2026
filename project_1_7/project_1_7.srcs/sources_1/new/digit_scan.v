module digit_scan(
    input  wire       clk,     // 板载 50MHz 主时钟
    input  wire       rst_n,   // 复位信号，低电平有效
    output reg  [3:0] an,      // 数码管位选信号 (低电平有效)
    output reg  [7:0] seg      // 8位段码信号 (对应你的传统 {dp,g,f,e,d,c,b,a} 顺序)
);

    // 时钟分频：约 0.5毫秒 循环切换一次数码管 (500Hz刷新率)
    reg [15:0] clk_cnt;
    reg [1:0]  scan_sel; 

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            clk_cnt  <= 16'd0;
            scan_sel <= 2'b00;
        end
        else begin
            if (clk_cnt == 16'd24_999) begin 
                clk_cnt  <= 16'd0;
                scan_sel <= scan_sel + 1'b1; 
            end
            else begin
                clk_cnt <= clk_cnt + 1'b1;
            end
        end
    end

    // 结合你验证正确的 case 编码：
    // 在你原本的基础上，把最高位(左数第一位)改为 1，就代表点亮小数点 dot！
    always @(*) begin
        case(scan_sel)
            2'b00: begin
                an  = 4'b0111;       // 选中最左边第 1 个数码管 (DIG1)
                seg = 8'b1011_1111;  // 显示 '0.' (在你原本的 8'b0011_1111 基础上将最高位改1亮起点)
            end
            2'b01: begin
                an  = 4'b1011;       // 选中左起第 2 个数码管 (DIG2)
                seg = 8'b1000_0110;  // 显示 '1.' (在你原本的 8'b0000_0110 基础上将最高位改1)
            end
            2'b10: begin
                an  = 4'b1101;       // 选中左起第 3 个数码管 (DIG3)
                seg = 8'b1101_1011;  // 显示 '2.' (在你原本的 8'b0101_1011 基础上将最高位改1)
            end
            2'b11: begin
                an  = 4'b1110;       // 选中最右边第 4 个数码管 (DIG4)
                seg = 8'b1100_1111;  // 显示 '3.' (在你原本的 8'b0100_1111 基础上将最高位改1)
            end
            default: begin
                an  = 4'b1111;       // 全灭
                seg = 8'b0000_0000;
            end
        endcase
    end

endmodule