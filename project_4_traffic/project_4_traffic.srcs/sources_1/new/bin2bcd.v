`timescale 1ns / 1ps

module bin2bcd
(
    input wire [13:0] data_bin,  // 输入14位二进制
    output reg [7:0] data_bcd    // 输出8位BCD (data_bcd[7:4]是十位, data_bcd[3:0]是个位)
);

integer i;
// 临时寄存器：14位原始数据 + 8位BCD空间（够放两位数） = 22位
// 如果你需要显示百位、千位，只需加大这个寄存器的宽度
reg [21:0] bcd_temp; 

always @(*) begin
    bcd_temp = {8'b0, data_bin}; // 高8位清零放BCD，低14位放二进制数据
    
    for (i = 0; i < 14; i = i + 1) begin
        // 1. 检查 BCD 槽位是否 > 4，如果是则加 3
        // 个位判断 (在 bcd_temp 的 17:14 位，因为二进制占了14位)
        if (bcd_temp[17:14] > 4) 
            bcd_temp[17:14] = bcd_temp[17:14] + 3;
            
        // 十位判断 (在 bcd_temp 的 21:18 位)
        if (bcd_temp[21:18] > 4) 
            bcd_temp[21:18] = bcd_temp[21:18] + 3;

        // 2. 整体左移一位
        bcd_temp = bcd_temp << 1;
    end

    // 3. 赋值输出
    data_bcd[7:4] = bcd_temp[21:18]; // 十位
    data_bcd[3:0] = bcd_temp[17:14]; // 个位
end

endmodule