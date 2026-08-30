# MIG byte lane A contains an unused spare input ISERDES (no pad attached).
# The Vivado placer may park it anywhere in the clock region, e.g. at
# ILOGIC_X0Y199, which is outside the PHASER_IN clock channel of the byte
# lane and makes route_design fail (Route 35-7, PHASER_IN.ICLK ->
# ILOGIC.CLK). Pin it to the lane's DM position, which is inside the
# byte channel.

set lane_a_spare [get_cells -hier -quiet -filter {NAME =~ */ddr_phy_4lanes_0.u_ddr_phy_4lanes/ddr_byte_lane_A.ddr_byte_lane_A/ddr_byte_group_io/input_[0].iserdes_dq_.iserdesdq}]
if { [llength $lane_a_spare] > 0 } {
    set_property LOC ILOGIC_X0Y162 $lane_a_spare
}
