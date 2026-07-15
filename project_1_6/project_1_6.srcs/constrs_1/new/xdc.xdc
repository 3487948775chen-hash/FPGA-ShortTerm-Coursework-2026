## 时钟信号 (50MHz)
set_property PACKAGE_PIN W19 [get_ports clk_50M]
set_property IOSTANDARD LVCMOS33 [get_ports clk_50M]

## 按键 (KEY0)
set_property PACKAGE_PIN F4 [get_ports key_in]
set_property IOSTANDARD LVCMOS33 [get_ports key_in]

## 复位电平开关 (SW0)
set_property PACKAGE_PIN AA19 [get_ports sw_rst]
set_property IOSTANDARD LVCMOS33 [get_ports sw_rst]

## LED 灯 (D0 ~ D7)
set_property PACKAGE_PIN AA21 [get_ports {led_out[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[0]}]

set_property PACKAGE_PIN AA20 [get_ports {led_out[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[1]}]

set_property PACKAGE_PIN W22 [get_ports {led_out[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[2]}]

set_property PACKAGE_PIN W21 [get_ports {led_out[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[3]}]

set_property PACKAGE_PIN T20 [get_ports {led_out[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[4]}]

set_property PACKAGE_PIN R19 [get_ports {led_out[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[5]}]

set_property PACKAGE_PIN P19 [get_ports {led_out[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[6]}]

set_property PACKAGE_PIN U21 [get_ports {led_out[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led_out[7]}]