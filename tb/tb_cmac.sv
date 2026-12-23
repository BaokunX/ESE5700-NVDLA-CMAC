// ESE 5700 Project 2 -- self-checking testbench for cmac_top.
//
// Drives random but protocol-legal weight and data beats into the design
// under test (cmac_top) and, unless +define+NO_REF, into a frozen copy of the
// baseline NVDLA RTL (ref_cmac_top). A behavioral golden model predicts every
// output beat; both designs are checked against it, beat by beat, on
// out_pvld. Only the order of output beats is checked, so you may change
// the pipeline depth (the measured latency is printed). Lanes whose out_mask bit is 0 are not compared.
//
// Plusargs:
//   +seed=N         random seed (default 1)
//   +stripes=N      number of weight stripes (default 400)
//   +tclk=T         clock period in ns (default 2.0)
//   +bubbles=P      percent of cycles each input channel idles (default 25)
//   +power          the fixed power workload: seed 5700, 200 dense 16-beat
//                   stripes, no bubbles, ~40% zero activations (ReLU-like)
//   +vcd            dump cmac_top activity over the workload (first to last
//                   input beat) for power analysis
//   +vcdfile=F      VCD file name (default cmac.vcd)
// Defines:
//   NO_REF          do not instantiate the reference copy
//   GLS             gate-level simulation: annotate SDF_FILE onto the DUT
`timescale 1ns/1ps

module tb_cmac;

// ------------------------------------------------------------------ setup
integer seed, n_stripes, bubble_pct, p_zero_dat, p_zero_wt, p_skip_cell;
integer max_beats;
real    tclk;
reg     power_mode, dump_vcd;
reg [8*256-1:0] vcdfile;

initial begin
  if (!$value$plusargs("seed=%d", seed))         seed = 1;
  if (!$value$plusargs("stripes=%d", n_stripes)) n_stripes = 400;
  if (!$value$plusargs("tclk=%f", tclk))         tclk = 2.0;
  if (!$value$plusargs("bubbles=%d", bubble_pct)) bubble_pct = 25;
  power_mode  = $test$plusargs("power");
  dump_vcd    = $test$plusargs("vcd");
  if (!$value$plusargs("vcdfile=%s", vcdfile)) vcdfile = "cmac.vcd";
  p_zero_dat  = 30;
  p_zero_wt   = 20;
  p_skip_cell = 10;
  max_beats   = 16;
  if (power_mode) begin
    seed = 5700; n_stripes = 200; bubble_pct = 0;
    p_zero_dat = 40; p_zero_wt = 10; p_skip_cell = 0;
  end
end

// ---------------------------------------------------------- clock / reset
reg clk = 1'b0;
always begin
  #(tclk / 2.0) clk = ~clk;
end

reg rstn;

// ---------------------------------------------------------------- stimulus
reg         dat_pvld;
reg  [7:0]  dat_mask;
reg  [8:0]  dat_pd;
reg  [63:0] dat_data;
reg         wt_pvld;
reg  [7:0]  wt_mask;
reg  [3:0]  wt_sel;
reg  [63:0] wt_data;

wire        out_pvld,  r_out_pvld;
wire [3:0]  out_mask,  r_out_mask;
wire [8:0]  out_pd,    r_out_pd;
wire [75:0] out_data,  r_out_data;
wire        done,      r_done;

cmac_top dut (
   .clk(clk), .rstn(rstn)
  ,.dat_pvld(dat_pvld), .dat_mask(dat_mask), .dat_pd(dat_pd), .dat_data(dat_data)
  ,.wt_pvld(wt_pvld), .wt_mask(wt_mask), .wt_sel(wt_sel), .wt_data(wt_data)
  ,.out_pvld(out_pvld), .out_mask(out_mask), .out_pd(out_pd), .out_data(out_data)
  ,.done(done)
);

`ifndef NO_REF
ref_cmac_top u_ref (
   .clk(clk), .rstn(rstn)
  ,.dat_pvld(dat_pvld), .dat_mask(dat_mask), .dat_pd(dat_pd), .dat_data(dat_data)
  ,.wt_pvld(wt_pvld), .wt_mask(wt_mask), .wt_sel(wt_sel), .wt_data(wt_data)
  ,.out_pvld(r_out_pvld), .out_mask(r_out_mask), .out_pd(r_out_pd), .out_data(r_out_data)
  ,.done(r_done)
);
`else
assign r_out_pvld = 1'b0;
assign r_out_mask = 4'b0;
assign r_out_pd   = 9'b0;
assign r_out_data = 76'b0;
assign r_done     = 1'b0;
`endif

`ifdef GLS
initial begin
  `ifndef SDF_FILE
    `define SDF_FILE "cmac_top.sdf"
  `endif
  $sdf_annotate(`SDF_FILE, dut);
end
`endif

// ----------------------------------------------------------- golden model
// Shadow weights load on a weight beat; a stripe-start data beat copies each
// loaded shadow set into the active set (a cell with no new weights goes
// invalid); a weight beat in the same cycle as a stripe start loads the
// shadow AFTER the copy, i.e. it belongs to the next stripe.
reg signed [7:0] sh_w   [0:3][0:7];
reg              sh_nz  [0:3][0:7];
reg              sh_vld [0:3];
reg signed [7:0] ac_w   [0:3][0:7];
reg              ac_nz  [0:3][0:7];
reg              ac_vld [0:3];

localparam QD = 8192;
reg [3:0]  exp_mask [0:QD-1];
reg [8:0]  exp_pd   [0:QD-1];
reg [75:0] exp_data [0:QD-1];
integer    exp_cyc  [0:QD-1];
integer    n_exp, n_dut, n_ref, n_err, n_ref_err, n_macs, cyc;
integer    lat_min, lat_max;

task model_data_beat;
  input [7:0]  m;
  input [8:0]  pd;
  input [63:0] d;
  integer k, i;
  reg signed [18:0] acc;
  reg signed [7:0]  x;
  begin
    if (pd[5]) begin
      for (k = 0; k < 4; k = k + 1) begin
        ac_vld[k] = sh_vld[k];
        if (sh_vld[k])
          for (i = 0; i < 8; i = i + 1) begin
            ac_w[k][i]  = sh_nz[k][i] ? sh_w[k][i] : 8'sd0;
            ac_nz[k][i] = sh_nz[k][i];
          end
        sh_vld[k] = 1'b0;
      end
    end
    exp_data[n_exp % QD] = 76'b0;
    for (k = 0; k < 4; k = k + 1) begin
      acc = 19'sd0;
      for (i = 0; i < 8; i = i + 1) begin
        x = d[8*i +: 8];
        if (ac_vld[k] && m[i] && ac_nz[k][i]) begin
          acc = acc + ac_w[k][i] * x;
          n_macs = n_macs + 1;
        end
      end
      exp_data[n_exp % QD][19*k +: 19] = acc;
      exp_mask[n_exp % QD][k] = ac_vld[k];
    end
    exp_pd[n_exp % QD]  = pd;
    exp_cyc[n_exp % QD] = cyc;
    n_exp = n_exp + 1;
  end
endtask

task model_wt_beat;
  input [7:0]  m;
  input [3:0]  sel;
  input [63:0] d;
  integer k, i;
  begin
    for (k = 0; k < 4; k = k + 1)
      if (sel[k]) begin
        for (i = 0; i < 8; i = i + 1) begin
          if (m[i]) sh_w[k][i] = d[8*i +: 8];
          sh_nz[k][i] = m[i];
        end
        sh_vld[k] = 1'b1;
      end
  end
endtask

// --------------------------------------------------------------- checking
function [75:0] lane_mask;
  input [3:0] m;
  integer k;
  begin
    lane_mask = 76'b0;
    for (k = 0; k < 4; k = k + 1)
      if (m[k]) lane_mask[19*k +: 19] = {19{1'b1}};
  end
endfunction

always @(posedge clk) begin
  if (rstn && out_pvld) begin
    if (n_dut >= n_exp) begin
      $display("ERROR @%0t: DUT produced an output beat with none expected", $time);
      n_err = n_err + 1;
    end else if (out_mask !== exp_mask[n_dut % QD] || out_pd !== exp_pd[n_dut % QD] ||
                 (out_data & lane_mask(out_mask)) !== (exp_data[n_dut % QD] & lane_mask(out_mask))) begin
      if (n_err < 10)
        $display("ERROR @%0t: beat %0d: got mask %h pd %h data %h, expected mask %h pd %h data %h",
                 $time, n_dut, out_mask, out_pd, out_data & lane_mask(out_mask),
                 exp_mask[n_dut % QD], exp_pd[n_dut % QD], exp_data[n_dut % QD] & lane_mask(exp_mask[n_dut % QD]));
      n_err = n_err + 1;
    end
    if (n_dut < n_exp) begin
      if (cyc - exp_cyc[n_dut % QD] < lat_min) lat_min = cyc - exp_cyc[n_dut % QD];
      if (cyc - exp_cyc[n_dut % QD] > lat_max) lat_max = cyc - exp_cyc[n_dut % QD];
    end
    n_dut = n_dut + 1;
  end
  if (rstn && r_out_pvld) begin
    if (n_ref >= n_exp || r_out_mask !== exp_mask[n_ref % QD] || r_out_pd !== exp_pd[n_ref % QD] ||
        (r_out_data & lane_mask(r_out_mask)) !== (exp_data[n_ref % QD] & lane_mask(r_out_mask))) begin
      if (n_ref_err < 10)
        $display("TB-ERROR @%0t: reference RTL disagrees with the golden model at beat %0d", $time, n_ref);
      n_ref_err = n_ref_err + 1;
    end
    n_ref = n_ref + 1;
  end
end

// --------------------------------------------------------------- generator
integer s, k, i, nb, b, wt_left, cells_left;
reg [3:0]  plan;
reg [63:0] v;
reg [7:0]  m;
reg [31:0] r;
reg        st_issued;   // current stripe's start beat has gone out
integer    t_first, t_last;

// a random int8 lane vector and its nonzero mask; p_zero percent zeros
task rand_lanes;
  input  integer p_zero;
  output [63:0] dv;
  output [7:0]  mv;
  integer j;
  reg [7:0] e;
  begin
    for (j = 0; j < 8; j = j + 1) begin
      e = $random(seed);
      if (($random(seed) & 32'h7fffffff) % 100 < p_zero) e = 8'd0;
      dv[8*j +: 8] = e;
      mv[j] = (e != 8'd0);
    end
  end
endtask

function idle;
  input integer dummy;
  begin
    idle = (($random(seed) & 32'h7fffffff) % 100) < bubble_pct;
  end
endfunction

always @(posedge clk) cyc <= cyc + 1;

initial begin
  n_exp = 0; n_dut = 0; n_ref = 0; n_err = 0; n_ref_err = 0; n_macs = 0; cyc = 0;
  lat_min = 1 << 30; lat_max = 0;
  for (k = 0; k < 4; k = k + 1) begin sh_vld[k] = 1'b0; ac_vld[k] = 1'b0; end
  dat_pvld = 0; dat_mask = 0; dat_pd = 0; dat_data = 0;
  wt_pvld = 0; wt_mask = 0; wt_sel = 0; wt_data = 0;
  rstn = 1'b0;
  #0.01;
  repeat (5) @(posedge clk);
  #(tclk * 0.2) rstn = 1'b1;
  repeat (3) @(posedge clk);

  // Weights for stripe s+1 stream in while stripe s computes, as in NVDLA.
  // Stripe s's first data beat waits for all of its weights.
  s = 0;
  plan = 4'b1111;
  wt_left = 0; for (k = 0; k < 4; k = k + 1) if (plan[k]) wt_left = wt_left + 1;
  cells_left = 0;
  nb = 0; b = 0; st_issued = 0;
  t_first = -1;
  while (s < n_stripes) begin
    @(posedge clk);
    #(tclk * 0.2);
    dat_pvld = 0; wt_pvld = 0; wt_sel = 0;

    // ---- data channel: stripe s
    if (wt_left == 0 && !idle(0)) begin
      if (b == 0)
        nb = power_mode ? 16 : 1 + (($random(seed) & 32'h7fffffff) % max_beats);
      // directed corners on the first two stripes: full-scale operands
      if (s < 2 && !power_mode) begin
        v = (s == 0) ? {8{8'h80}} : {4{8'h7f, 8'h80}};
        m = 8'hff;
      end else
        rand_lanes(p_zero_dat, v, m);
      dat_pvld = 1; dat_data = v; dat_mask = m;
      r = $random(seed);
      dat_pd = {(s == n_stripes - 1 && b == nb - 1), 1'b0, (b == nb - 1), (b == 0), r[4:0]};
      if (t_first < 0) t_first = cyc;
      t_last = cyc;
      model_data_beat(dat_mask, dat_pd, dat_data);
      if (b == 0) begin
        st_issued = 1;
        // plan the next stripe's weight loads
        plan = 4'b0;
        for (k = 0; k < 4; k = k + 1)
          plan[k] = (($random(seed) & 32'h7fffffff) % 100) >= p_skip_cell;
        if (plan == 4'b0) plan[($random(seed) & 3)] = 1'b1;
        cells_left = 0; for (k = 0; k < 4; k = k + 1) if (plan[k]) cells_left = cells_left + 1;
      end
      b = b + 1;
      if (b == nb) begin
        b = 0; s = s + 1; st_issued = 0;
        wt_left = cells_left; cells_left = 0;
      end
    end

    // ---- weight channel: stripe s (before its start) or s+1 (after it)
    if (!idle(0)) begin
      if ((wt_left > 0) || (st_issued && cells_left > 0)) begin
        for (k = 0; k < 4 && !wt_pvld; k = k + 1)
          if (plan[k]) begin
            plan[k] = 1'b0;
            if (s == 0 && !power_mode && wt_left > 0) begin
              v = {8{8'h80}};
              m = 8'hff;
            end else
              rand_lanes(p_zero_wt, v, m);
            wt_pvld = 1; wt_sel = 4'b1 << k; wt_data = v; wt_mask = m;
            model_wt_beat(wt_mask, wt_sel, wt_data);
            if (wt_left > 0) wt_left = wt_left - 1; else cells_left = cells_left - 1;
          end
      end
    end
  end
  @(posedge clk);
  #(tclk * 0.2);
  dat_pvld = 0; wt_pvld = 0; wt_sel = 0;

  // drain
  i = 0;
`ifdef NO_REF
  while (i < 200 && n_dut < n_exp) begin
`else
  while (i < 200 && (n_dut < n_exp || n_ref < n_exp)) begin
`endif
    @(posedge clk);
    i = i + 1;
  end

  $display("------------------------------------------------------------");
  $display("tb_cmac: %0d stripes, %0d output beats expected, %0d from DUT, %0d nonzero MACs",
           n_stripes, n_exp, n_dut, n_macs);
  $display("tb_cmac: DUT latency %0d..%0d cycles, input window %0d cycles (%0d..%0d)",
           lat_min, lat_max, t_last - t_first + 1, t_first, t_last);
`ifndef NO_REF
  if (n_ref_err != 0 || n_ref != n_exp)
    $display("tb_cmac: WARNING reference RTL mismatched the golden model (%0d errors, %0d/%0d beats): testbench bug, tell the TAs",
             n_ref_err, n_ref, n_exp);
`endif
  if (n_err == 0 && n_dut == n_exp)
    $display("tb_cmac: PASS");
  else
    $display("tb_cmac: FAIL (%0d mismatches, %0d of %0d beats received)", n_err, n_dut, n_exp);
  $display("------------------------------------------------------------");
  $finish;
end

// ------------------------------------------------------------- power dump
initial begin
  #0.001;  // after the plusargs are read
  if (dump_vcd) begin
    wait (t_first >= 0);
    $dumpfile(vcdfile);
    $dumpvars(0, dut);
    wait (s >= n_stripes);
    $dumpoff;
  end
end

endmodule
