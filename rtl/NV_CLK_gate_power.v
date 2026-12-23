// ESE 5700 Project 2 -- stand-in for the NVDLA vlib clock gate.
//
// NVDLA's NV_CLK_gate_power instantiates a foundry ICG cell (CKLNQD12) that
// the course library does not have. cmac_top ties every SLCG enable high, so
// in the baseline each gated clock is just the core clock; this module is
// NVDLA's own VLIB_BYPASS_POWER_CG behavior. Clock gating is one of the
// optimizations open to you: let Genus insert library ICGs, or replace this
// body with an instance of the library's integrated clock-gating cell.
module NV_CLK_gate_power (clk, reset_, clk_en, clk_gated);
input  clk, reset_, clk_en;
output clk_gated;
assign clk_gated = clk;
endmodule
