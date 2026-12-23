// ESE 5700 Project 2 -- top level of the design under test.
//
// Wraps one NVDLA nv_small convolution MAC partition (NV_NVDLA_CMAC_core:
// 4 MAC cells x 8 int8 lanes = 32 multipliers per cycle) with flat buses and
// the chip-level test/clock-override pins tied off. Synthesize, place and
// route THIS module. You may change anything below it, but keep this port
// list and the transaction-level behavior checked by tb/tb_cmac.sv.
//
// Input beats (one per cycle when *_pvld = 1):
//   weight beat: wt_sel one-hot picks the MAC cell whose shadow weights load;
//                wt_mask[i] = 1 marks lane i nonzero (wt_data lane i valid).
//   data beat:   dat_data is broadcast to all four cells; dat_mask as above;
//                dat_pd[5] = stripe start (shadow -> active weight swap),
//                dat_pd[6] = stripe end, dat_pd[8] = layer end.
// Output beat (one per data beat): out_data[19k +: 19] = signed dot product
// of cell k's active weights with the activations; out_mask[k] = cell k held
// valid weights; out_pd = the beat's dat_pd.
//
// Inside NVDLA, mac2accu_pvld/pd run 3 cycles AHEAD of mac2accu_mask/data
// (the accumulator uses the head start to read its SRAM). This wrapper delays
// pvld/pd by those 3 cycles so all four outputs are aligned at the boundary.
module cmac_top (
   input          clk
  ,input          rstn
  ,input          dat_pvld
  ,input  [7:0]   dat_mask
  ,input  [8:0]   dat_pd
  ,input  [63:0]  dat_data
  ,input          wt_pvld
  ,input  [7:0]   wt_mask
  ,input  [3:0]   wt_sel
  ,input  [63:0]  wt_data
  ,output         out_pvld
  ,output [3:0]   out_mask
  ,output [8:0]   out_pd
  ,output [75:0]  out_data
  ,output         done
);

wire       core_pvld;
wire [8:0] core_pd;

NV_NVDLA_CMAC_core u_core (
   .nvdla_core_clk                (clk)
  ,.nvdla_core_rstn               (rstn)
  ,.dla_clk_ovr_on_sync           (1'b0)
  ,.global_clk_ovr_on_sync        (1'b0)
  ,.tmc2slcg_disable_clock_gating (1'b0)
  ,.slcg_op_en                    (7'h7f)
  ,.reg2dp_op_en                  (1'b1)
  ,.reg2dp_conv_mode              (1'b0)
  ,.sc2mac_dat_pvld               (dat_pvld)
  ,.sc2mac_dat_mask               (dat_mask)
  ,.sc2mac_dat_pd                 (dat_pd)
  ,.sc2mac_dat_data0              (dat_data[ 7: 0])
  ,.sc2mac_dat_data1              (dat_data[15: 8])
  ,.sc2mac_dat_data2              (dat_data[23:16])
  ,.sc2mac_dat_data3              (dat_data[31:24])
  ,.sc2mac_dat_data4              (dat_data[39:32])
  ,.sc2mac_dat_data5              (dat_data[47:40])
  ,.sc2mac_dat_data6              (dat_data[55:48])
  ,.sc2mac_dat_data7              (dat_data[63:56])
  ,.sc2mac_wt_pvld                (wt_pvld)
  ,.sc2mac_wt_mask                (wt_mask)
  ,.sc2mac_wt_sel                 (wt_sel)
  ,.sc2mac_wt_data0               (wt_data[ 7: 0])
  ,.sc2mac_wt_data1               (wt_data[15: 8])
  ,.sc2mac_wt_data2               (wt_data[23:16])
  ,.sc2mac_wt_data3               (wt_data[31:24])
  ,.sc2mac_wt_data4               (wt_data[39:32])
  ,.sc2mac_wt_data5               (wt_data[47:40])
  ,.sc2mac_wt_data6               (wt_data[55:48])
  ,.sc2mac_wt_data7               (wt_data[63:56])
  ,.mac2accu_pvld                 (core_pvld)
  ,.mac2accu_mask                 (out_mask)
  ,.mac2accu_mode                 ()
  ,.mac2accu_pd                   (core_pd)
  ,.mac2accu_data0                (out_data[18: 0])
  ,.mac2accu_data1                (out_data[37:19])
  ,.mac2accu_data2                (out_data[56:38])
  ,.mac2accu_data3                (out_data[75:57])
  ,.dp2reg_done                   (done)
);

// realign pvld/pd with data (see header)
reg [2:0] pvld_d;
reg [8:0] pd_d1, pd_d2, pd_d3;
always @(posedge clk or negedge rstn) begin
  if (!rstn) pvld_d <= 3'b0;
  else       pvld_d <= {pvld_d[1:0], core_pvld};
end
always @(posedge clk) begin
  if (core_pvld) pd_d1 <= core_pd;
  if (pvld_d[0]) pd_d2 <= pd_d1;
  if (pvld_d[1]) pd_d3 <= pd_d2;
end
assign out_pvld = pvld_d[2];
assign out_pd   = pd_d3;

endmodule
