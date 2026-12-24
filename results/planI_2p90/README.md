# Plan I Sign-off Results (2.90 ns)

This directory archives the local sign-off reports and PPA summary for the **2.90 ns** NVDLA CMAC implementation. Power was evaluated using gate-level VCD from passing GLS with re-extracted Quantus parasitics.

## 1. PPA Comparison

| Metric | Unoptimized Baseline | Class Sign-off | Plan I (2.90 ns) | vs. Baseline | vs. Class Sign-off |
| --- | --- | --- | --- | --- | --- |
| Clock Period (ns) | 5.20 | 4.10 | **2.90** | -44.23% | -29.27% |
| Frequency (MHz) | 192.31 | 243.90 | **344.83** | +79.31% | +41.38% |
| Throughput (GMAC/s) | 6.15 | 7.80 | **11.03** | +79.35% | +41.41% |
| Core Area (um^2) | 53,880 | 36,557 | **40,574** | -24.70% | +10.99% |
| Power (mW) | 1.959 | 2.169 | **3.373** | +72.19% | +55.53% |
| Energy/MAC (pJ) | 0.3184 | 0.2780 | **0.3057** | -4.00% | +9.97% |
| FOM (lower is better) | 89,198 | 41,660 | **35,972** | -59.67% | -13.65% |

> **Note:** Baseline power used RTL VCD (~2.14% activity annotation coverage), whereas the 2.90 ns version uses gate-level VCD. Power, Energy/MAC, and FOM comparisons against Baseline are for reference only; area and frequency are directly comparable.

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

## 4. Known Notes and Caveats

- **Local sign-off only:** Results have not undergone official TA sign-off certification.
- **VCD annotation header:** Calculation logs show 100% VCD activity annotation coverage, while the power report header still displays 0% (discrepancy pending verification).
- **Pending checks:** 94 clock-gating SE unconstrained endpoints and 1 `no-drive` warning remain to be verified.
- **Final target:** Recommended as the final version since the remaining 12 ps setup margin is close to the physical timing limit.
