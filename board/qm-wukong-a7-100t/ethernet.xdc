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

create_clock -period 8.000 -name eth_rx_clk [get_ports eth_rx_clk]
set_input_delay -add_delay -clock eth_rx_clk -max 6.00 [get_ports { eth_rxd* eth_rx_dv eth_rx_er }]
set_input_delay -add_delay -clock eth_rx_clk -min 0.00 [get_ports { eth_rxd* eth_rx_dv eth_rx_er }]

create_clock -period 8.000 -name eth_gtx_clk [get_ports eth_gtx_clk]
set_output_delay -add_delay -clock eth_gtx_clk -max 2.50 [get_ports { eth_txd* eth_tx_en eth_tx_er }]
set_output_delay -add_delay -clock eth_gtx_clk -min 0.00 [get_ports { eth_txd* eth_tx_en eth_tx_er }]

create_clock -period 40.000 -name eth_tx_clk [get_ports eth_tx_clk]
set_output_delay -add_delay -clock eth_tx_clk -max 12.00 [get_ports { eth_txd* eth_tx_en }]
set_output_delay -add_delay -clock eth_tx_clk -min  0.00 [get_ports { eth_txd* eth_tx_en }]
