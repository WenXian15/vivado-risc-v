# MIG byte lane A contains a filler input ISERDES slice (input_[0], no pad
# attached) that MIG instantiates beside the DM position to complete the
# byte channel. Two issues arise from it:
#
# 1. The Vivado placer may park it anywhere in the clock region (e.g. at
#    ILOGIC_X0Y199), outside the PHASER_IN clock channel of the byte lane,
#    which makes route_design fail (Route 35-7, PHASER_IN.ICLK ->
#    ILOGIC.CLK). Pin it to the lane's DM position (ILOGIC_X0Y162).
#
# 2. MIG wires its IDELAYE2 IDATAIN to a constant, which trips the bitgen
#    DRC REQP-83 ("IDATAIN must be connected"). The slice is functionally
#    dead (data input tied to GND, outputs unused), so the DRC is waived.
#
# Note: control-flow statements (if) are not allowed in XDC files, so
# -quiet is used to tolerate cells being absent (e.g. during OOC
# synthesis of the top level).

set lane_a_spare [get_cells -hier -quiet -filter {NAME =~ */ddr_phy_4lanes_0.u_ddr_phy_4lanes/ddr_byte_lane_A.ddr_byte_lane_A/ddr_byte_group_io/input_[0].iserdes_dq_.iserdesdq}]
set_property -quiet LOC ILOGIC_X0Y162 $lane_a_spare

set_property -quiet SEVERITY Warning [get_drc_checks REQP-83]
