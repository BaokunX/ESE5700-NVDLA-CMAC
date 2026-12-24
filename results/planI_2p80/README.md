# Plan I at 2.80 ns (357.14 MHz)

Innovus post-route view_tt recheck with source latency reset in memory. Setup +32 ps, hold +122 ps, reset removal +52 ps. See verified/ for full clocks. Raw flow reports in raw/ retain the original latency settings. This is a single-view check. Tempus signoff remains open.

CTS skew 49 ps against 50 ps. Pre-ECO route power 3.683 mW. Zero DRC and antenna violations. The reset ECO clears the one real fanout violation. RTL passed 200 stripes with 3200 output beats and 7 cycles of latency.

## Reproduce from the repository root

The archived Genus netlist used a 2.50 ns synthesis constraint. Keep constraints/cmac_top.sdc at 2.80 ns for implementation. Use the course Cadence environment.

```sh
mkdir -p out
cp results/planI_2p80/cmac_top.syn.v out/
make vcd SIM=xrun
PNR_UTIL=0.95 PNR_AR=1.0 PNR_PINS=lr PNR_TAG=planI make pnr STAGES="floorplan place cts route"
innovus -no_gui -batch -files results/planI_2p80/recheck.tcl
innovus -no_gui -batch -files results/planI_2p80/reset_eco/fix.tcl
innovus -no_gui -batch -files results/planI_2p80/reset_eco/audit.tcl
```

experiments.csv records rejected 2.70 ns trials. All three ECO variants started from skew3. No Plan J overrides are active.

## Final reset ECO

Use out/db/fixed.enc.dat after the two additional commands above. The original route database is preserved. This patch targets the archived placement and checks the original load count.

ECO_RST_PD (BUFX8) takes nine adjacent RN pins from FE_OFN2_rstn. Fanout falls from 35 to 27 and 9 against 32. Counts in change.txt include one driver per net. See [fanout](reset_eco/fanout.rpt) for the 20 remaining clock entries (C) and zero real violations (R).

Setup, hold and removal margins are unchanged. Recovery is +2.172 ns. DRC, antenna and connectivity passed. The restored power estimate uses a separate session and should not be interpreted as a measured saving.
