## 时钟与复位 (时钟 W19，复位你可以绑定到任意按键如 KEY0=F4)
set_property -dict { PACKAGE_PIN W19   IOSTANDARD LVCMOS33 } [get_ports clk]
set_property -dict { PACKAGE_PIN F4    IOSTANDARD LVCMOS33 } [get_ports rst_n]

## 四个不带译码数码管 - 段选信号 (高电平点亮)
set_property -dict { PACKAGE_PIN N15   IOSTANDARD LVCMOS33 } [get_ports {dig_out[0]}]
set_property -dict { PACKAGE_PIN R17   IOSTANDARD LVCMOS33 } [get_ports {dig_out[1]}]
set_property -dict { PACKAGE_PIN P16   IOSTANDARD LVCMOS33 } [get_ports {dig_out[2]}]
set_property -dict { PACKAGE_PIN N14   IOSTANDARD LVCMOS33 } [get_ports {dig_out[3]}]
set_property -dict { PACKAGE_PIN N13   IOSTANDARD LVCMOS33 } [get_ports {dig_out[4]}]
set_property -dict { PACKAGE_PIN R16   IOSTANDARD LVCMOS33 } [get_ports {dig_out[5]}]
set_property -dict { PACKAGE_PIN P15   IOSTANDARD LVCMOS33 } [get_ports {dig_out[6]}]
set_property -dict { PACKAGE_PIN P17   IOSTANDARD LVCMOS33 } [get_ports {dig_out[7]}]

## 四个不带译码数码管 - 片选信号 (低电平选中)
set_property -dict { PACKAGE_PIN R14   IOSTANDARD LVCMOS33 } [get_ports {dig_cs[0]}]
set_property -dict { PACKAGE_PIN R18   IOSTANDARD LVCMOS33 } [get_ports {dig_cs[1]}]
set_property -dict { PACKAGE_PIN T18   IOSTANDARD LVCMOS33 } [get_ports {dig_cs[2]}]
set_property -dict { PACKAGE_PIN N17   IOSTANDARD LVCMOS33 } [get_ports {dig_cs[3]}]

## 两个带译码静态数码管 - 芯片A (右边秒个位)
set_property -dict { PACKAGE_PIN P14   IOSTANDARD LVCMOS33 } [get_ports {dig_a[0]}]
set_property -dict { PACKAGE_PIN U18   IOSTANDARD LVCMOS33 } [get_ports {dig_a[1]}]
set_property -dict { PACKAGE_PIN U17   IOSTANDARD LVCMOS33 } [get_ports {dig_a[2]}]
set_property -dict { PACKAGE_PIN AB18  IOSTANDARD LVCMOS33 } [get_ports {dig_a[3]}]

## 两个带译码静态数码管 - 芯片B (左边秒十位)
set_property -dict { PACKAGE_PIN AA18  IOSTANDARD LVCMOS33 } [get_ports {dig_b[0]}]
set_property -dict { PACKAGE_PIN W17   IOSTANDARD LVCMOS33 } [get_ports {dig_b[1]}]
set_property -dict { PACKAGE_PIN V17   IOSTANDARD LVCMOS33 } [get_ports {dig_b[2]}]
set_property -dict { PACKAGE_PIN AB20  IOSTANDARD LVCMOS33 } [get_ports {dig_b[3]}]