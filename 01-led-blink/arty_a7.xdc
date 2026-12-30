## Arty A7 pin constraints for led_blink

## 100 MHz system clock
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -name sys_clk -period 10.000 [get_ports clk]

## BTN0 (reads high when pressed)
set_property -dict {PACKAGE_PIN D9 IOSTANDARD LVCMOS33} [get_ports rst]

## LED LD4
set_property -dict {PACKAGE_PIN H5 IOSTANDARD LVCMOS33} [get_ports led]

## Configuration bank voltage
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
