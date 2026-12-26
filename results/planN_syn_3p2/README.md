# PLAN N · Genus synthesis at 3.20 ns

The two-stage MAC uses carry-save reduction, MAC retiming and clock gating. The synthesis netlist matches the input to Skew6 byte for byte. Genus reports 9,852 leaf cells (1,896 sequential and 7,956 combinational), 0 ps slack, 0 ps TNS and no violating paths.

| Design | Period (ns) | Cell area (µm²) | Power (mW) | Energy/MAC (pJ) | FOM ↓ |
|---|---:|---:|---:|---:|---:|
| Baseline | 5.20 | 51,171.066 | 4.28745 | 0.696711 | 264,839.2 |
| PLAN N | 3.20 | 36,818.010 | 4.95652 | 0.495652 | **83,423.6** |

At the shorter period, estimated power rose by 15.6%, but energy per MAC fell by 28.9%. Cell area fell by 28.0%. Together with the shorter cycle, these changes reduced synthesis FOM by **68.50%**. Each row uses its own clock constraint, so the difference includes the change in frequency.

## Calculation and sources

Four eight-lane cells provide 32 MACs per cycle at full throughput. Energy per MAC (pJ) = power (mW) × period (ns) / 32. Synthesis FOM (µm²·pJ·ns) = (cell area / 0.70) × energy per MAC × period. The 70% utilization assumption estimates core area from mapped cells. Genus also reports 11,422.076 µm² of net area, which is excluded from this estimate.

For PLAN N, (36,818.010 / 0.70) × (4.95652 × 3.20 / 32) × 3.20 = **83,423.6**. Calculations use unrounded energy. The [physical implementation](../planN_ECO1/README.md) uses routed dimensions and gate-level activity, so compare scores within each stage.

- December baseline at 5.20 ns — [QoR](../baseline/syn_qor.rpt), [area](../baseline/syn_area.rpt), [power](../baseline/syn_power.rpt)
- PLAN N — [QoR](syn_qor.rpt), [area](syn_area.rpt), [RTL activity-based power](syn_power.rpt), [gates](syn_gates.rpt), [clock gating](syn_clock_gating.rpt), [timing](syn_timing.rpt), [20 timing paths](syn_timing_top20.rpt)
