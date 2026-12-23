# ESE 5700 Project 2 -- timing constraints for cmac_top.
#
# The ONLY values you may change are CLK_PERIOD and, after CTS, the clock
# propagation mode (the scripts handle that). Do not add false paths,
# multicycle paths, case analysis or other exceptions. The official sign-off
# (handout 3.3) times your design with this file and your CLK_PERIOD.

set CLK_PERIOD 5.20   ;# ns. Baseline target.

create_clock -name clk -period $CLK_PERIOD [get_ports clk]

# Single-corner sign-off: one analysis view serves both setup and hold, so
# the uncertainty below is the only margin (jitter plus an OCV allowance).
set_clock_uncertainty -setup 0.050 [get_clocks clk]
set_clock_uncertainty -hold  0.020 [get_clocks clk]
set_clock_transition 0.030 [get_clocks clk]

# The block sits between registered neighbors: 20% of the period is spent
# outside it on each side.
set IN_PORTS [remove_from_collection [all_inputs] [get_ports clk]]
set_input_delay  [expr 0.2 * $CLK_PERIOD] -clock clk $IN_PORTS
set_output_delay [expr 0.2 * $CLK_PERIOD] -clock clk [all_outputs]

# Drive and load: a mid-strength library inverter.
set_driving_cell -lib_cell INVX4 $IN_PORTS
set_load 0.005 [all_outputs]

set_max_transition 0.150 [current_design]
set_max_fanout 32 [current_design]
