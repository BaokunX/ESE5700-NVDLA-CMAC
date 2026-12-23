# NVDLA CMAC reproduction

Independent study of the SL_CC techniques described in ESE 5700 Project 2 Review, pp. 3–4. The reported 1.325 ns period and 5,500 FOM are reference targets. No experiments have run here yet.

1. Establish a baseline in rtl/ and tb/. Verify signed INT8 dot products, masks, stripe transitions, throughput and latency.
2. Use scripts/ to generate a carry-save tree and compare register cuts. Test input register removal separately.
3. In flow/, compare a 2.2 ns synthesis target with tighter physical timing. Schedule skew by register rank and verify propagated clocks, setup, hold and SDF simulation.
4. In results/, record the commit, corner, workload, area, power and period for each passing run. FOM = area_um2 * power_mW * period_ns^2 / 32.

Keep PDKs and tool databases outside version control.
