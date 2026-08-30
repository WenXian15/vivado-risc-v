#-----------------------------------------------------------
#                Ethernet / GMII                           -
#-----------------------------------------------------------

## Realtek RTL8211EG PHY (QMTech Wukong onboard GbE)
set_property -dict { PACKAGE_PIN H2   IOSTANDARD LVCMOS33 } [get_ports { eth_mdio_clock }]; # mdc
set_property -dict { PACKAGE_PIN H1   IOSTANDARD LVCMOS33 } [get_ports { eth_mdio_data  }]; # mdio
set_property -dict { PACKAGE_PIN R1   IOSTANDARD LVCMOS33 } [get_ports { eth_mdio_reset }]; # phy rst_n, active low
set_property -dict { PACKAGE_PIN M2   IOSTANDARD LVCMOS33 } [get_ports { eth_tx_clk     }];
set_property -dict { PACKAGE_PIN U1   IOSTANDARD LVCMOS33 } [get_ports { eth_gtx_clk     }];
set_property -dict { PACKAGE_PIN P4   IOSTANDARD LVCMOS33 } [get_ports { eth_rx_clk     }];
set_property -dict { PACKAGE_PIN L3   IOSTANDARD LVCMOS33 } [get_ports { eth_rx_dv      }];
set_property -dict { PACKAGE_PIN U5   IOSTANDARD LVCMOS33 } [get_ports { eth_rx_er      }];
set_property -dict { PACKAGE_PIN M4   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[0]     }];
set_property -dict { PACKAGE_PIN N3   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[1]     }];
set_property -dict { PACKAGE_PIN N4   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[2]     }];
set_property -dict { PACKAGE_PIN P3   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[3]     }];
set_property -dict { PACKAGE_PIN R3   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[4]     }];
set_property -dict { PACKAGE_PIN T3   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[5]     }];
set_property -dict { PACKAGE_PIN T4   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[6]     }];
set_property -dict { PACKAGE_PIN T5   IOSTANDARD LVCMOS33 } [get_ports { eth_rxd[7]     }];
set_property -dict { PACKAGE_PIN T2   IOSTANDARD LVCMOS33 } [get_ports { eth_tx_en      }];
set_property -dict { PACKAGE_PIN J1   IOSTANDARD LVCMOS33 } [get_ports { eth_tx_er      }];
set_property -dict { PACKAGE_PIN R2   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[0]     }];
set_property -dict { PACKAGE_PIN P1   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[1]     }];
set_property -dict { PACKAGE_PIN N2   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[2]     }];
set_property -dict { PACKAGE_PIN N1   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[3]     }];
set_property -dict { PACKAGE_PIN M1   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[4]     }];
set_property -dict { PACKAGE_PIN L2   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[5]     }];
set_property -dict { PACKAGE_PIN K2   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[6]     }];
set_property -dict { PACKAGE_PIN K1   IOSTANDARD LVCMOS33 } [get_ports { eth_txd[7]     }];
set_property -dict { PACKAGE_PIN U4   IOSTANDARD LVCMOS33 } [get_ports { eth_col        }];
set_property -dict { PACKAGE_PIN U2   IOSTANDARD LVCMOS33 } [get_ports { eth_crs        }];

# RX: 125 MHz source-synchronous input. RTL8211EG launches data with
# ~2.5 ns of hold after the clock edge, so the minimum input delay is
# positive.
create_clock -period 8.000 -name eth_rx_clk [get_ports eth_rx_clk]
set_input_delay -add_delay -clock eth_rx_clk -max 6.00 [get_ports { eth_rxd* eth_rx_dv eth_rx_er }]
set_input_delay -add_delay -clock eth_rx_clk -min 2.50 [get_ports { eth_rxd* eth_rx_dv eth_rx_er }]

# The rocket ethernet core (100 MHz) resets the MAC (125 MHz GTX domain)
# asynchronously. Reset assertion is intentionally asynchronous; the IP's
# internal reset synchronizers handle deassertion.
set_false_path -to [get_pins -hier -quiet -filter {NAME =~ *eth_mac_inst* && REF_PIN_NAME == R}]

# The design runs gigabit only: the MAC always selects the on-chip 125 MHz
# GTX clock (mii_select = 0), so the PHY's 10/100 M tx_clk is an unused,
# asynchronous clock. Do not create a clock on the eth_gtx_clk output port -
# it is forwarded from the internal 125 MHz tree and a second definition
# there just creates false cross-domain paths.

create_clock -period 40.000 -name eth_tx_clk [get_ports eth_tx_clk]
set_clock_groups -asynchronous -group [get_clocks eth_tx_clk] \
    -group [get_clocks -quiet {eth_rx_clk clk_out1_riscv_clk_wiz_0_0 clk_out2_riscv_clk_wiz_0_0 clk_out3_riscv_clk_wiz_0_0 clk_out4_riscv_clk_wiz_0_0}]
