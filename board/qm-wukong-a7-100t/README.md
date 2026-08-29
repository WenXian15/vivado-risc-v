# QMTech Wukong (XC7A100T, FGG676)

Support for the QMTech Wukong Artix-7 100T FPGA board:
https://github.com/ChinaQMTECH/QM_XC7A100T_WUKONG_BOARD

Build with:

    ./make.py BOARD=qm-wukong-a7-100t CONFIG=rocket64b2 bitstream

The design uses the board's RTL8211EG PHY in GMII mode (125 MHz GTX clock
generated on-chip) and the onboard DDR3 (256 MB, SSTL135, bank 16).

## Board revisions

Pin assignments target **board revision V2/V3**. For revision V1, change:

| Signal    | V2/V3 pin | V1 pin |
|-----------|-----------|--------|
| sys_clock | M21       | M22    |
| reset     | M6        | J8     |

Revision V1 has no onboard microSD slot; the SD pins in `sdc.xdc` (and the
SD controller in the block design) only apply to V2/V3.

## Vivado versions

BD scripts are provided for Vivado 2025.1, 2025.2 and 2026.1
(`riscv-2025.1.tcl` etc.).
