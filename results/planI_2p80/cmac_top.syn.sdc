# ####################################################################

#  Created by Genus(TM) Synthesis Solution 23.10-p004_1 on Wed Dec 23 14:54:04 EST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design cmac_top

create_clock -name "clk" -period 2.5 -waveform {0.0 1.25} [get_ports clk]
set_clock_transition 0.03 [get_clocks clk]
group_path -name cg_enable_group_clk -through [list \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST81/enable]  \
  [get_pins RC_CG_HIER_INST81/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST82/enable]  \
  [get_pins RC_CG_HIER_INST82/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST84/enable]  \
  [get_pins RC_CG_HIER_INST84/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST85/enable]  \
  [get_pins RC_CG_HIER_INST85/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST81/enable]  \
  [get_pins RC_CG_HIER_INST81/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST82/enable]  \
  [get_pins RC_CG_HIER_INST82/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST84/enable]  \
  [get_pins RC_CG_HIER_INST84/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST85/enable]  \
  [get_pins RC_CG_HIER_INST85/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/RC_CGIC_INST/E]  \
  [get_pins RC_CG_DECLONE_HIER_INST/enable]  \
  [get_pins RC_CG_DECLONE_HIER_INST/enable]  \
  [get_pins RC_CG_DECLONE_HIER_INST/RC_CGIC_INST/E]  \
  [get_pins RC_CG_DECLONE_HIER_INST/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST81/enable]  \
  [get_pins RC_CG_HIER_INST81/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST82/enable]  \
  [get_pins RC_CG_HIER_INST82/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST84/enable]  \
  [get_pins RC_CG_HIER_INST84/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST85/enable]  \
  [get_pins RC_CG_HIER_INST85/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/RC_CGIC_INST/E]  \
  [get_pins RC_CG_DECLONE_HIER_INST/enable]  \
  [get_pins RC_CG_DECLONE_HIER_INST/RC_CGIC_INST/E]  \
  [get_pins RC_CG_DECLONE_HIER_INST/enable]  \
  [get_pins RC_CG_DECLONE_HIER_INST/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST81/enable]  \
  [get_pins RC_CG_HIER_INST81/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST82/enable]  \
  [get_pins RC_CG_HIER_INST82/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST84/enable]  \
  [get_pins RC_CG_HIER_INST84/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST85/enable]  \
  [get_pins RC_CG_HIER_INST85/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/RC_CGIC_INST/E]  \
  [get_pins RC_CG_DECLONE_HIER_INST/enable]  \
  [get_pins RC_CG_DECLONE_HIER_INST/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST81/enable]  \
  [get_pins RC_CG_HIER_INST81/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST82/enable]  \
  [get_pins RC_CG_HIER_INST82/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST84/enable]  \
  [get_pins RC_CG_HIER_INST84/RC_CGIC_INST/E]  \
  [get_pins RC_CG_HIER_INST85/enable]  \
  [get_pins RC_CG_HIER_INST85/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST27/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST28/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST29/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST30/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST31/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST32/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST33/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST34/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST35/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST36/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST37/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST38/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST39/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST40/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST41/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST42/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST43/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST44/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST45/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST46/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST47/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST48/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST49/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST50/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST52/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST53/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST54/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST55/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST56/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST57/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST58/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST59/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST60/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST61/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST62/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST63/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST64/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST65/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST66/RC_CGIC_INST/E]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/enable]  \
  [get_pins u_core_u_active_RC_CG_HIER_INST67/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_0_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_1_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_2_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST68/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST69/RC_CGIC_INST/E]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/enable]  \
  [get_pins u_core_u_mac_3_RC_CG_HIER_INST70/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST71/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST72/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST73/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST74/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST75/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST76/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST77/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST78/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST79/RC_CGIC_INST/E]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/enable]  \
  [get_pins u_core_u_rt_out_RC_CG_HIER_INST80/RC_CGIC_INST/E] ]
set_load -pin_load 0.005 [get_ports out_pvld]
set_load -pin_load 0.005 [get_ports {out_mask[3]}]
set_load -pin_load 0.005 [get_ports {out_mask[2]}]
set_load -pin_load 0.005 [get_ports {out_mask[1]}]
set_load -pin_load 0.005 [get_ports {out_mask[0]}]
set_load -pin_load 0.005 [get_ports {out_pd[8]}]
set_load -pin_load 0.005 [get_ports {out_pd[7]}]
set_load -pin_load 0.005 [get_ports {out_pd[6]}]
set_load -pin_load 0.005 [get_ports {out_pd[5]}]
set_load -pin_load 0.005 [get_ports {out_pd[4]}]
set_load -pin_load 0.005 [get_ports {out_pd[3]}]
set_load -pin_load 0.005 [get_ports {out_pd[2]}]
set_load -pin_load 0.005 [get_ports {out_pd[1]}]
set_load -pin_load 0.005 [get_ports {out_pd[0]}]
set_load -pin_load 0.005 [get_ports {out_data[75]}]
set_load -pin_load 0.005 [get_ports {out_data[74]}]
set_load -pin_load 0.005 [get_ports {out_data[73]}]
set_load -pin_load 0.005 [get_ports {out_data[72]}]
set_load -pin_load 0.005 [get_ports {out_data[71]}]
set_load -pin_load 0.005 [get_ports {out_data[70]}]
set_load -pin_load 0.005 [get_ports {out_data[69]}]
set_load -pin_load 0.005 [get_ports {out_data[68]}]
set_load -pin_load 0.005 [get_ports {out_data[67]}]
set_load -pin_load 0.005 [get_ports {out_data[66]}]
set_load -pin_load 0.005 [get_ports {out_data[65]}]
set_load -pin_load 0.005 [get_ports {out_data[64]}]
set_load -pin_load 0.005 [get_ports {out_data[63]}]
set_load -pin_load 0.005 [get_ports {out_data[62]}]
set_load -pin_load 0.005 [get_ports {out_data[61]}]
set_load -pin_load 0.005 [get_ports {out_data[60]}]
set_load -pin_load 0.005 [get_ports {out_data[59]}]
set_load -pin_load 0.005 [get_ports {out_data[58]}]
set_load -pin_load 0.005 [get_ports {out_data[57]}]
set_load -pin_load 0.005 [get_ports {out_data[56]}]
set_load -pin_load 0.005 [get_ports {out_data[55]}]
set_load -pin_load 0.005 [get_ports {out_data[54]}]
set_load -pin_load 0.005 [get_ports {out_data[53]}]
set_load -pin_load 0.005 [get_ports {out_data[52]}]
set_load -pin_load 0.005 [get_ports {out_data[51]}]
set_load -pin_load 0.005 [get_ports {out_data[50]}]
set_load -pin_load 0.005 [get_ports {out_data[49]}]
set_load -pin_load 0.005 [get_ports {out_data[48]}]
set_load -pin_load 0.005 [get_ports {out_data[47]}]
set_load -pin_load 0.005 [get_ports {out_data[46]}]
set_load -pin_load 0.005 [get_ports {out_data[45]}]
set_load -pin_load 0.005 [get_ports {out_data[44]}]
set_load -pin_load 0.005 [get_ports {out_data[43]}]
set_load -pin_load 0.005 [get_ports {out_data[42]}]
set_load -pin_load 0.005 [get_ports {out_data[41]}]
set_load -pin_load 0.005 [get_ports {out_data[40]}]
set_load -pin_load 0.005 [get_ports {out_data[39]}]
set_load -pin_load 0.005 [get_ports {out_data[38]}]
set_load -pin_load 0.005 [get_ports {out_data[37]}]
set_load -pin_load 0.005 [get_ports {out_data[36]}]
set_load -pin_load 0.005 [get_ports {out_data[35]}]
set_load -pin_load 0.005 [get_ports {out_data[34]}]
set_load -pin_load 0.005 [get_ports {out_data[33]}]
set_load -pin_load 0.005 [get_ports {out_data[32]}]
set_load -pin_load 0.005 [get_ports {out_data[31]}]
set_load -pin_load 0.005 [get_ports {out_data[30]}]
set_load -pin_load 0.005 [get_ports {out_data[29]}]
set_load -pin_load 0.005 [get_ports {out_data[28]}]
set_load -pin_load 0.005 [get_ports {out_data[27]}]
set_load -pin_load 0.005 [get_ports {out_data[26]}]
set_load -pin_load 0.005 [get_ports {out_data[25]}]
set_load -pin_load 0.005 [get_ports {out_data[24]}]
set_load -pin_load 0.005 [get_ports {out_data[23]}]
set_load -pin_load 0.005 [get_ports {out_data[22]}]
set_load -pin_load 0.005 [get_ports {out_data[21]}]
set_load -pin_load 0.005 [get_ports {out_data[20]}]
set_load -pin_load 0.005 [get_ports {out_data[19]}]
set_load -pin_load 0.005 [get_ports {out_data[18]}]
set_load -pin_load 0.005 [get_ports {out_data[17]}]
set_load -pin_load 0.005 [get_ports {out_data[16]}]
set_load -pin_load 0.005 [get_ports {out_data[15]}]
set_load -pin_load 0.005 [get_ports {out_data[14]}]
set_load -pin_load 0.005 [get_ports {out_data[13]}]
set_load -pin_load 0.005 [get_ports {out_data[12]}]
set_load -pin_load 0.005 [get_ports {out_data[11]}]
set_load -pin_load 0.005 [get_ports {out_data[10]}]
set_load -pin_load 0.005 [get_ports {out_data[9]}]
set_load -pin_load 0.005 [get_ports {out_data[8]}]
set_load -pin_load 0.005 [get_ports {out_data[7]}]
set_load -pin_load 0.005 [get_ports {out_data[6]}]
set_load -pin_load 0.005 [get_ports {out_data[5]}]
set_load -pin_load 0.005 [get_ports {out_data[4]}]
set_load -pin_load 0.005 [get_ports {out_data[3]}]
set_load -pin_load 0.005 [get_ports {out_data[2]}]
set_load -pin_load 0.005 [get_ports {out_data[1]}]
set_load -pin_load 0.005 [get_ports {out_data[0]}]
set_load -pin_load 0.005 [get_ports done]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports rstn]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports dat_pvld]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_mask[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[8]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_pd[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[63]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[62]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[61]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[60]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[59]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[58]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[57]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[56]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[55]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[54]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[53]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[52]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[51]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[50]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[49]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[48]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[47]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[46]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[45]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[44]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[43]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[42]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[41]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[40]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[39]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[38]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[37]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[36]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[35]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[34]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[33]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[32]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[31]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[30]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[29]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[28]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[27]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[26]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[25]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[24]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[23]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[22]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[21]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[20]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[19]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[18]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[17]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[16]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[15]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[14]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[13]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[12]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[11]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[10]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[9]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[8]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {dat_data[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports wt_pvld]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_mask[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_sel[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_sel[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_sel[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_sel[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[63]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[62]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[61]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[60]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[59]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[58]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[57]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[56]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[55]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[54]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[53]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[52]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[51]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[50]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[49]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[48]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[47]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[46]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[45]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[44]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[43]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[42]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[41]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[40]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[39]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[38]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[37]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[36]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[35]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[34]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[33]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[32]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[31]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[30]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[29]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[28]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[27]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[26]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[25]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[24]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[23]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[22]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[21]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[20]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[19]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[18]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[17]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[16]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[15]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[14]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[13]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[12]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[11]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[10]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[9]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[8]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {wt_data[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports out_pvld]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_mask[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_mask[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_mask[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_mask[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[8]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_pd[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[75]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[74]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[73]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[72]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[71]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[70]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[69]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[68]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[67]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[66]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[65]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[64]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[63]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[62]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[61]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[60]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[59]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[58]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[57]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[56]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[55]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[54]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[53]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[52]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[51]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[50]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[49]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[48]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[47]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[46]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[45]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[44]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[43]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[42]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[41]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[40]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[39]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[38]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[37]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[36]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[35]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[34]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[33]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[32]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[31]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[30]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[29]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[28]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[27]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[26]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[25]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[24]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[23]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[22]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[21]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[20]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[19]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[18]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[17]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[16]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[15]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[14]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[13]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[12]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[11]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[10]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[9]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[8]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports {out_data[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 0.5 [get_ports done]
set_max_fanout 32.000 [current_design]
set_max_transition 0.15 [current_design]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports rstn]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports dat_pvld]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[7]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[6]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[5]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[4]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[3]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[2]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[1]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_mask[0]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[8]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[7]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[6]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[5]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[4]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[3]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[2]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[1]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_pd[0]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[63]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[62]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[61]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[60]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[59]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[58]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[57]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[56]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[55]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[54]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[53]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[52]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[51]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[50]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[49]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[48]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[47]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[46]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[45]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[44]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[43]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[42]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[41]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[40]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[39]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[38]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[37]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[36]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[35]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[34]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[33]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[32]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[31]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[30]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[29]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[28]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[27]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[26]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[25]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[24]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[23]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[22]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[21]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[20]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[19]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[18]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[17]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[16]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[15]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[14]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[13]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[12]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[11]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[10]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[9]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[8]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[7]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[6]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[5]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[4]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[3]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[2]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[1]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {dat_data[0]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports wt_pvld]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[7]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[6]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[5]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[4]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[3]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[2]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[1]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_mask[0]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_sel[3]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_sel[2]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_sel[1]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_sel[0]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[63]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[62]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[61]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[60]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[59]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[58]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[57]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[56]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[55]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[54]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[53]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[52]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[51]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[50]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[49]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[48]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[47]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[46]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[45]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[44]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[43]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[42]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[41]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[40]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[39]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[38]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[37]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[36]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[35]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[34]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[33]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[32]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[31]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[30]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[29]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[28]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[27]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[26]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[25]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[24]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[23]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[22]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[21]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[20]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[19]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[18]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[17]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[16]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[15]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[14]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[13]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[12]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[11]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[10]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[9]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[8]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[7]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[6]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[5]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[4]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[3]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[2]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[1]}]
set_driving_cell -lib_cell INVX4 -library slow_vdd1v0 -pin "Y" [get_ports {wt_data[0]}]
set_clock_uncertainty -setup 0.05 [get_clocks clk]
set_clock_uncertainty -hold 0.02 [get_clocks clk]
