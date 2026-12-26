# PLAN N ECO1 · Physical implementation

PLAN N ECO1 closed timing at **2.810 ns** (355.87 MHz). [Signoff STA](sta_metrics.txt) shows 3 ps of setup slack and 41 ps of hold slack, with zero transition, capacitance or fanout violations. [Final checks](checks.txt) recorded a passing gate-level simulation, zero DRC results and an LVS match.

| Design | Period (ns) | Core (µm²) | Power (mW) | Energy/MAC (pJ) | FOM ↓ |
|---|---:|---:|---:|---:|---:|
| [Baseline](../baseline_gls52/README.md) | 5.20 | 53,880.390 | 2.30135 | 0.3740 | 104,778.1 |
| [PLAN I](../planI_2p90/reports/fom.rpt) | 2.90 | 40,574.196 | 3.37338 | 0.3057 | 35,971.7 |
| [PLAN N ECO1](fom.rpt) | **2.81** | **36,837.504** | 3.26492 | **0.2867** | **29,677.4** |

The final score is **71.68% below baseline** and **17.50% below PLAN I**. Relative to PLAN I, core area fell by 9.2%, energy per MAC by 6.2% and period by 3.1%. The baseline draws less power but spends more time per cycle, which raises its energy per MAC.

## Calculation and sources

Energy per MAC (pJ) = [post-route power](signoff_power.rpt) (mW) × period (ns) / 32 at peak throughput. Physical FOM (µm²·pJ·ns) = routed core area × energy per MAC × period. Using unrounded inputs gives 36,837.504 × (3.26491986 × 2.810 / 32) × 2.810 ≈ **29,677.4**.

The [baseline rerun and activity summaries](../baseline_gls52/README.md) document the corrected baseline database and the 3,200-cycle gate-level workloads. The [Genus synthesis comparison](../planN_syn_3p2/README.md) uses estimated area and a separate power model.
