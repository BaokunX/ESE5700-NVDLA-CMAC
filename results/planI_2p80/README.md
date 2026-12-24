# Plan I at 2.80 ns (357.14 MHz)

Innovus post-route view_tt recheck with source latency reset in memory. Setup +32 ps, hold +122 ps, reset removal +52 ps. See verified/ for full clocks. Raw flow reports in raw/ retain the original latency settings. This is a single-view check. Tempus signoff remains open.

CTS skew 49 ps against 50 ps. Route power 3.683 mW. Zero DRC and antenna violations. One real max-fanout violation remains. RTL passed 200 stripes with 3200 output beats and 7 cycles of latency.

## Reproduce from the repository root

The archived Genus netlist used a 2.50 ns synthesis constraint. Keep constraints/cmac_top.sdc at 2.80 ns for implementation. Use the course Cadence environment.

```sh
mkdir -p out
cp results/planI_2p80/cmac_top.syn.v out/
make vcd SIM=xrun
PNR_UTIL=0.95 PNR_AR=1.0 PNR_PINS=lr PNR_TAG=planI make pnr STAGES="floorplan place cts route"
innovus -no_gui -batch -files results/planI_2p80/recheck.tcl
```

experiments.csv records rejected 2.70 ns trials. All three ECO variants started from skew3. No Plan J overrides are active.
