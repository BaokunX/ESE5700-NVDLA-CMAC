# Plan I Sign-off Results (2.90 ns)

This directory archives the local sign-off reports and PPA summary for the **2.90 ns** NVDLA CMAC implementation. Power was evaluated using gate-level VCD from passing GLS with re-extracted Quantus parasitics.

## 1. PPA Comparison

| Metric | Unoptimized Baseline | Class Sign-off | Plan I (2.90 ns) | vs. Baseline | vs. Class Sign-off |
| --- | --- | --- | --- | --- | --- |
| Clock Period (ns) | 5.20 | 4.10 | **2.90** | -44.23% | -29.27% |
| Frequency (MHz) | 192.31 | 243.90 | **344.83** | +79.31% | +41.38% |
| Throughput (GMAC/s) | 6.15 | 7.80 | **11.03** | +79.35% | +41.41% |
| Core Area (um^2) | 53,880 | 36,557 | **40,574** | -24.70% | +10.99% |
| Power (mW) | 2.30135 | 2.169 | **3.373** | +46.58% | +55.53% |
| Energy/MAC (pJ) | 0.3740 | 0.2780 | **0.3057** | -18.25% | +9.97% |
| FOM (lower is better) | 104,778.1 | 41,660 | **35,972** | -65.67% | -13.65% |

> The [5.20 ns baseline rerun](../baseline_gls52/README.md) uses gate-level VCD. Runtime logs confirm full annotation for both designs.

## 2. Power Breakdown and FOM

| Power Component | Power (mW) | Share |
| --- | --- | --- |
| Internal Power | 2.19516 | 65.07% |
| Switching Power | 1.17748 | 34.91% |
| Leakage Power | 0.000735 | 0.02% |
| **Total Power** | **3.37338** | **100%** |

Per `tools/fom.py`:
- `E_MAC = (P * T_clk) / 32 = 0.3057 pJ`
- `FOM = A * E_MAC * T_clk = 35971.7` (13.65% FOM improvement over the class sign-off version)

## 3. Timing and Verification Sign-off

| Check | Class Sign-off (4.10 ns) | Plan I (2.90 ns) |
| --- | --- | --- |
| Setup WNS | +91 ps | **+12 ps (+0.012 ns)** |
| Setup TNS / Violations | 0 / 0 | **0 / 0** |
| Hold WNS | +126 ps | **+69 ps (+0.069 ns)** |
| Hold Violations | 0 | **0** |
| DRV / DRC Violations | 0 / 0 | **0 / 0** |
| LVS | MATCH | **MATCH** |
| SDF GLS | PASS | **PASS** |
| Power Workload GLS | PASS | **PASS** |

- DRC and LVS reuse the original verified run after confirming identical DEF, GDS, netlist, and SPEF.
- Reports archived under `results/planI_2p90/reports/` (`fom.rpt`, `signoff_power.rpt`, `signoff_power_hier.rpt`).

