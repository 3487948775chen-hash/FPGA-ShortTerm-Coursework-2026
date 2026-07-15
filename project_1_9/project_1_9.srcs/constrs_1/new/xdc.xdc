## =====================================================================
## 1. 系统时钟与复位 (根据你的原约束，主时钟在 H4)
## =====================================================================
set_property PACKAGE_PIN H4 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

# 复位信号，低电平有效。
# 注意：因为原约束中复位用了 F4，而 F4 在一些硬件图里对应的是 KEY0。
# 如果你想用按键做复位就保持 F4；如果 F4 被用来做加减按键了，复位需要换成别的引脚（这里暂定 W19）
set_property PACKAGE_PIN F4 [get_ports rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

## =====================================================================
## 2. 核心修改：8位拨码开关 (sw[7:0])
## =====================================================================
# A数：sw[7:4]
set_property PACKAGE_PIN AB21 [get_ports {sw[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[7]}]

set_property PACKAGE_PIN AB22 [get_ports {sw[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[6]}]

set_property PACKAGE_PIN U20 [get_ports {sw[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[5]}]

set_property PACKAGE_PIN V20 [get_ports {sw[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[4]}]

# B数：sw[3:0]
set_property PACKAGE_PIN Y19 [get_ports {sw[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[3]}]

set_property PACKAGE_PIN V18 [get_ports {sw[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[2]}]

set_property PACKAGE_PIN V19 [get_ports {sw[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[1]}]

set_property PACKAGE_PIN AA19 [get_ports {sw[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[0]}]

## =====================================================================
## 3. 核心修改：加减转换按键 (key_sign)
## =====================================================================
# 将原本的 sign 信号改为了按键信号 key_sign，绑定到硬件按键（例如 KEY0 对应的 F4）
set_property PACKAGE_PIN D2 [get_ports key_sign]
set_property IOSTANDARD LVCMOS33 [get_ports key_sign]

## =====================================================================
## 4. 数码管部分 (保持原样不动)
## =====================================================================
# 数码管位选 (an)
set_property PACKAGE_PIN N17 [get_ports {an[3]}]
set_property PACKAGE_PIN T18 [get_ports {an[2]}]
set_property PACKAGE_PIN R18 [get_ports {an[1]}]
set_property PACKAGE_PIN R14 [get_ports {an[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[0]}]

# 数码管段选 (seg)
set_property PACKAGE_PIN P17 [get_ports {seg[7]}]
set_property PACKAGE_PIN P15 [get_ports {seg[6]}]
set_property PACKAGE_PIN R16 [get_ports {seg[5]}]
set_property PACKAGE_PIN N13 [get_ports {seg[4]}]
set_property PACKAGE_PIN N14 [get_ports {seg[3]}]
set_property PACKAGE_PIN P16 [get_ports {seg[2]}]
set_property PACKAGE_PIN R17 [get_ports {seg[1]}]
set_property PACKAGE_PIN N15 [get_ports {seg[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[0]}]