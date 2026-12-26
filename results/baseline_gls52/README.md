# Baseline gate-level power at 5.20 ns

The unchanged baseline route checkpoint has a core area of 53,880.390 µm². Tempus reported setup WNS +23 ps, hold WNS +182 ps, zero TNS and no slew, capacitance or fanout violations. All three SDF power workloads passed over 3,200 input cycles.

## Activity verification

The static power report headers display 0% coverage. The runtime VCD reader and the activity summary immediately before power computation both report full net coverage. The counts below are transcribed from the respective logs. Zero-toggle nets are annotated nets that stayed constant.

| Run and log | Inputs | Flop outputs | Total nets | Zero toggles | Value changes | Window (µs) | DUT cycles |
|---|---:|---:|---:|---:|---:|---:|---:|
| Baseline · gls52/pw.txt | 161/161 | 1680/1680 | 13023/13023 | 32 | 14,573,250 | 16.6348 | 9 |
| PLAN I · PlanI_2p9_signoff/out/power.log | 161/161 | 2303/2303 | 13093/13093 | 22 | 12,501,056 | 9.2771 | 7 |
| PLAN N · ECO1/ep.txt | 161/161 | 2063/2063 | 12487/12487 | 26 | 10,765,553 | 8.98919 | 6 |

## Baseline report summary

| Component | Power (mW) |
|---|---:|
| Internal | 1.49301793 |
| Switching | 0.80757686 |
| Leakage | 0.00075692 |
| Total as reported | 2.30135172 |

The previous 1.959 mW result used RTL activity. The new gate-level estimate gives 0.37396965 pJ/MAC and a FOM of 104,778.1 µm²·pJ·ns at 32 MACs/cycle.

## Repeat the measurement

Use a clean gls52 subdirectory in the baseline project with its Makefile, scripts, constraints, tb, ref and rtl. Copy the two Tcl files here and main's [Tempus script](../../scripts/tempus.tcl) into that directory as export.tcl, power52.tcl and sta52.tcl. The parent directory must contain the baseline database at `out/db/route.enc.dat`. Check that CLK_PERIOD is 5.20 ns.

```bash
set -e
innovus -no_gui -batch -files export.tcl -log exp > ex.txt 2>&1
tempus -no_gui -batch -files sta52.tcl -log out/tempus > sta.txt 2>&1
make gls_power > gp.txt 2>&1
grep 'tb_cmac: PASS' gp.txt
innovus -no_gui -batch -files power52.tcl -log out/power > pw.txt 2>&1
grep -E 'Total annotation coverage|Total Nets :|zero toggles' pw.txt
grep 'Total Power:' out/reports/signoff_power.rpt
```

Recheck net counts and reported power before computing FOM. The original run files remain in Baseline52_PPA/gls52 on the course server.
