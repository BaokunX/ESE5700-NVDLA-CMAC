# ESE 5700 Project 2 — NVDLA CMAC

**[PLAN N ECO1](results/planN_ECO1)** runs at 2.810 ns (355.87 MHz) with a six-cycle input-to-output latency. The four cells sustain a peak of 32 signed INT8 MACs per cycle, or 11.39 GMAC/s. Compared with [PLAN I](https://github.com/BaokunX/ESE5700-NVDLA-CMAC/tree/PLAN-I), core area fell by 9.2% and estimated FOM fell by 17.5%.

## Synthesis results

| Design | Period (ns) | Cell area (µm²) | Power (mW) | Energy/MAC (pJ) | FOM ↓ |
|---|---:|---:|---:|---:|---:|
| Baseline | 5.20 | 51,171.066 | 4.28745 | 0.696711 | 264,839.2 |
| PLAN N | 3.20 | 36,818.010 | 4.95652 | 0.495652 | **83,423.6** |

[Genus reports and FOM calculation](results/planN_syn_3p2/README.md) use 70% utilization to estimate core area. PLAN N reduced synthesis FOM by 68.50% against the archived 5.20 ns baseline.

## Physical results

[Physical implementation report](results/planN_ECO1/README.md) · Routed area, signoff timing and FOM comparison

All three 3,200-cycle gate-level workloads passed. [Runtime activity summaries](results/baseline_gls52/README.md) show 100% net coverage for all three runs despite the conflicting 0% report headers. Power is a post-route estimate based on simulated activity.

| Design | Period (ns) | Core (µm²) | Power (mW) | Energy/MAC (pJ) | FOM ↓ |
|---|---:|---:|---:|---:|---:|
| [Baseline](https://github.com/BaokunX/ESE5700-NVDLA-CMAC/tree/baseline) | 5.20 | 53,880.390 | 2.30135 | 0.3740 | 104,778.1 |
| [PLAN I](results/planI_2p90/README.md) | 2.90 | 40,574.196 | 3.37338 | 0.3057 | 35,971.7 |
| [PLAN N ECO1](results/planN_ECO1/fom.rpt) | **2.81** | **36,837.504** | 3.26492 | **0.2867** | **29,677.4** |

Energy per MAC = power × period / 32. FOM = core area × energy per MAC × period (µm²·pJ·ns). The [baseline rerun](results/baseline_gls52/README.md) uses its own routed database, re-extracted parasitics and SDF gate-level activity. Compared with baseline, ECO1 draws 41.9% more power at its faster clock, uses 23.3% less energy per MAC and reduces FOM by 71.7%.

## Two-stage MAC datapath

Each [MAC cell](rtl/nvdla/NV_NVDLA_CMAC_CORE_mac.v) accepts eight activation/weight pairs. Lane validity and nonzero masks suppress inactive contributions.

1. **Multiply and register.** Eight signed products enter 18-bit product registers. This boundary separates multiplication from the reduction tree.
2. **Reduce and register.** Sign-extend to 19 bits. Six 3:2 compressors reduce the operand count from 8 → 6 → 4 → 3 → 2. Each compressor produces a sum and a shifted carry. Only the last two operands require a carry-propagating addition. The 19-bit output accommodates the largest positive dot product, 8 × (−128) × (−128) = 131,072.

Combining reduction and final addition removes an intermediate register bank at the cost of a longer second stage. The [core](rtl/nvdla/NV_NVDLA_CMAC_core.v) selects `in_dat_pd_d1` for output metadata, aligned with the MAC's second valid register. The two stages describe the arithmetic block. GLS measured six cycles across the complete DUT.

## Useful skew and timing closure

The CTS script identifies 524 retimed first-stage registers and sets the CCOpt insertion delay at their CK pins. A negative target asks CTS to deliver the clock later at that sink. This gives the incoming multiply path more setup time while reducing its hold margin and the next stage's setup budget. The table lists requested offsets in ps. Actual clock arrivals depend on the routed tree.

Trials 1–5 used a common target for all 524 first-stage registers. Trial 6 kept the same target for 523 registers and gave one register a separate target. The table below identifies that register and its clock pin.

| Trial 6 register | Clock pin | CCOpt insertion delay target |
|---|---|---:|
| u\_core\_u\_mac\_1/retime\_s1\_45\_reg | CK | −210 ps |
| Other 523 first-stage registers | CK | −150 ps |

Trial 7 added a group with a −180 ps target. Trials 8–10 tested further implementations. Each run below links to its CTS script and STA summary. Runs with identical targets can produce different routed clock trees.

| Run | Period (ns) | Default (ps) | Local (ps) | Setup WNS (ps) | Hold WNS (ps) |
|---|---:|---:|---:|---:|---:|
| [Skew1](results/planN_ECO1/Skew1) | 2.80 | -100 | — | -36 | +61 |
| [Skew2](results/planN_ECO1/Skew2) | 2.80 | -100 | — | -29 | +50 |
| [Skew3](results/planN_ECO1/Skew3) | 2.80 | -150 | — | -41 | +65 |
| [Skew4](results/planN_ECO1/Skew4) | 2.80 | -200 | — | -81 | +32 |
| [Skew5](results/planN_ECO1/Skew5) | 2.80 | -125 | — | -56 | +79 |
| [Skew6](results/planN_ECO1/Skew6) | 2.80 | -150 | -210 | -7 | +39 |
| [Skew7](results/planN_ECO1/Skew7) | 2.80 | -150 | −210 and −180 | -8 | +76 |
| [Skew8](results/planN_ECO1/Skew8) | 2.80 | -150 | -210 | -51 | -35 |
| [Skew9](results/planN_ECO1/Skew9) | 2.80 | -150 | -190 | +24 | -37 |
| [Skew10](results/planN_ECO1/Skew10) | 2.80 | -150 | -190 | -89 | +44 |
| [ECO1](results/planN_ECO1/sta_metrics.txt) | **2.81** | −150 | −210 | **+3** | **+41** |

Skew9 met setup but missed hold by 37 ps. Skew6 had the smallest setup deficit among runs with positive hold slack. Restoring that layout and relaxing the period by 10 ps covered the 7 ps deficit. After the physical repair and fresh extraction, setup and hold TNS were both zero, with no transition, capacitance or fanout violations.

## Final DRC repair

1. Restore the Skew6 routed checkpoint at 2.80 ns, then apply the 2.81 ns SDC and propagated clocks in [eco.tcl](eco.tcl).
2. Replace the M5–M6 via at (31.9, 139.175) µm with `editChangeVia -from M6_M5_2x1_HV_W -to M6_M5_2x1_HV_E -at {31.9 139.175}`. This keeps the via location fixed and changes the asymmetric enclosure orientation.
3. Compare sorted routing entries within the DEF NETS section. The changed Metal5 entry retained its endpoints and changed only the via master. Restricting the comparison to signal nets excluded unrelated power-stripe ordering differences.
4. Recheck geometry, connectivity and antenna rules, re-extract RC, then export updated DEF, GDS and netlists. [Final checks](results/planN_ECO1/checks.txt) show zero Pegasus DRC results, LVS MATCH, and passing timing and power-workload gate simulations.

University of Pennsylvania · Digital Integrated Circuits and VLSI Fundamentals · Fall 2026

This course project explores how RTL and physical design choices affect the area, energy per MAC, and clock period of an INT8 convolution MAC unit. Four parallel cells each compute an eight-lane signed dot product, yielding 32 MACs per fully utilized cycle.

## Design and verification plan

- **RTL and simulation** — Check signed arithmetic, masks, weight updates, stripe boundaries, and output validity. Maintain one data beat and one weight beat per cycle with at most 12 cycles of latency.
- **Synthesis** — Compare carry-save adder trees, pipeline register placement, and clock gating in Genus.
- **Physical design** — Evaluate floorplan utilization, clock skew, and routing in Innovus.
- **Sign-off** — Check setup and hold with extracted parasitics in Tempus, run gate-level simulation, and estimate workload power.

## Repository layout

| Directory | Purpose |
| --- | --- |
| rtl/ | Verilog design variants |
| tb/ | Testbench and functional checks |
| scripts/ | RTL generation and analysis |
| flow/ | Synthesis, place and route, and sign-off scripts |
| results/ | Experiment summaries and PPA comparisons |

## Evaluation

For each run, record the source revision, workload, timing corner, slack, and measured power. At 32 MACs per cycle, energy per MAC in pJ equals power in mW times period in ns divided by 32. The project figure of merit is core area in µm² times energy per MAC times clock period. Lower values are better.

The repository currently contains the project structure and experiment plan. Keep technology libraries and generated tool databases outside version control.