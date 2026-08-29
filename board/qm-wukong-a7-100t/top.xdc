set_property BITSTREAM.CONFIG.UNUSEDPIN pulldown [current_design]
set_property BITSTREAM.GENERAL.COMPRESS true [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.SPI_FALL_EDGE YES [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]

## Internal Vref for DDR3 (SSTL135) in bank 16
set_property INTERNAL_VREF 0.675 [get_iobanks 16]

## 50 MHz system clock (QMTech Wukong V2/V3; V1 uses pin M22)
set_property -dict { PACKAGE_PIN M21 IOSTANDARD LVCMOS33 } [get_ports sys_clock]
create_clock -name sys_clk_pin -period 20.00 [get_ports sys_clock]

## Reset button, active low (QMTech Wukong V2/V3; V1 uses pin J8)
set_property -dict { PACKAGE_PIN M6 IOSTANDARD LVCMOS33 } [get_ports reset];
