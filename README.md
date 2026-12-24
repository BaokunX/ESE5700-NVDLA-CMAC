# ESE 5700 Project 2 — NVDLA CMAC
Current implementation: [Plan I at 2.90 ns](results/planI_2p90/README.md). Earlier baseline results are preserved below.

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