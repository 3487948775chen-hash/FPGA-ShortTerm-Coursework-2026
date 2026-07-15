## ====================================================================
## 时钟与复位约束 (Clock & Reset)
## ====================================================================
## 板载 50MHz 主时钟 (FPGA_GCLK_50M)
set_property -dict { PACKAGE_PIN W19   IOSTANDARD LVCMOS33 } [get_ports { clk }]; 

## 复位信号：这里绑定到 3x3 键盘矩阵的 KEY0 上 (按下为低电平)
set_property -dict { PACKAGE_PIN F4    IOSTANDARD LVCMOS33 } [get_ports { rst_n }]; 

## ====================================================================
## 4位动态数码管 端口约束 (7-Segment Display)
## ====================================================================
## 1. 位选信号 an[3:0] (DigitronCS_Out) —— 低电平选中点亮
## an[0]对应最右边(DIG4)，an[3]对应最左边(DIG1)
set_property -dict { PACKAGE_PIN N17   IOSTANDARD LVCMOS33 } [get_ports { an[3] }]; // DIG1 (左1)
set_property -dict { PACKAGE_PIN T18   IOSTANDARD LVCMOS33 } [get_ports { an[2] }]; // DIG2 (左2)
set_property -dict { PACKAGE_PIN R18   IOSTANDARD LVCMOS33 } [get_ports { an[1] }]; // DIG3 (左3)
set_property -dict { PACKAGE_PIN R14   IOSTANDARD LVCMOS33 } [get_ports { an[0] }]; // DIG4 (右1)

## 段码信号 seg[7:0]
set_property -dict { PACKAGE_PIN P17   IOSTANDARD LVCMOS33 } [get_ports { seg[7] }]; // 小数点 dp
set_property -dict { PACKAGE_PIN P15   IOSTANDARD LVCMOS33 } [get_ports { seg[6] }]; // g
set_property -dict { PACKAGE_PIN R16   IOSTANDARD LVCMOS33 } [get_ports { seg[5] }]; // f
set_property -dict { PACKAGE_PIN N13   IOSTANDARD LVCMOS33 } [get_ports { seg[4] }]; // e
set_property -dict { PACKAGE_PIN N14   IOSTANDARD LVCMOS33 } [get_ports { seg[3] }]; // d
set_property -dict { PACKAGE_PIN P16   IOSTANDARD LVCMOS33 } [get_ports { seg[2] }]; // c
set_property -dict { PACKAGE_PIN R17   IOSTANDARD LVCMOS33 } [get_ports { seg[1] }]; // b
set_property -dict { PACKAGE_PIN N15   IOSTANDARD LVCMOS33 } [get_ports { seg[0] }]; // a