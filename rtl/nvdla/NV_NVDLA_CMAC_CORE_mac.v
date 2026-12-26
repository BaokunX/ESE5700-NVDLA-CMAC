// ================================================================
// NVDLA Open Source Project
//
// Copyright(c) 2016 - 2017 NVIDIA Corporation. Licensed under the
// NVDLA Open Hardware License; Check "LICENSE" which comes with
// this distribution for more information.
// ================================================================
// File Name: NV_NVDLA_CMAC_CORE_mac.v
//
// Plan N: Two-stage pipelined MAC with CSA compression tree
// Stage 1: 8 signed INT8 multiplications
// Stage 2: CSA reduction tree + final CPA
// ================================================================

`define DESIGNWARE_NOEXIST 1

module NV_NVDLA_CMAC_CORE_mac (
    nvdla_core_clk,
    nvdla_wg_clk,
    nvdla_core_rstn,
    cfg_is_wg,
    cfg_reg_en,
    dat_actv_data,
    dat_actv_nz,
    dat_actv_pvld,
    wt_actv_data,
    wt_actv_nz,
    wt_actv_pvld,
    mac_out_data,
    mac_out_pvld
);

// ================================================================
// Input and output ports
// ================================================================

input nvdla_core_clk;
input nvdla_wg_clk;
input nvdla_core_rstn;
input cfg_is_wg;
input cfg_reg_en;

input [63:0] dat_actv_data;
input [7:0]  dat_actv_nz;
input [7:0]  dat_actv_pvld;

input [63:0] wt_actv_data;
input [7:0]  wt_actv_nz;
input [7:0]  wt_actv_pvld;

output [18:0] mac_out_data;
output        mac_out_pvld;

// ================================================================
// Unpack activation data
// ================================================================

wire signed [7:0] dat_actv_data0 = dat_actv_data[7:0];
wire signed [7:0] dat_actv_data1 = dat_actv_data[15:8];
wire signed [7:0] dat_actv_data2 = dat_actv_data[23:16];
wire signed [7:0] dat_actv_data3 = dat_actv_data[31:24];
wire signed [7:0] dat_actv_data4 = dat_actv_data[39:32];
wire signed [7:0] dat_actv_data5 = dat_actv_data[47:40];
wire signed [7:0] dat_actv_data6 = dat_actv_data[55:48];
wire signed [7:0] dat_actv_data7 = dat_actv_data[63:56];

// ================================================================
// Unpack weight data
// ================================================================

wire signed [7:0] wt_actv_data0 = wt_actv_data[7:0];
wire signed [7:0] wt_actv_data1 = wt_actv_data[15:8];
wire signed [7:0] wt_actv_data2 = wt_actv_data[23:16];
wire signed [7:0] wt_actv_data3 = wt_actv_data[31:24];
wire signed [7:0] wt_actv_data4 = wt_actv_data[39:32];
wire signed [7:0] wt_actv_data5 = wt_actv_data[47:40];
wire signed [7:0] wt_actv_data6 = wt_actv_data[55:48];
wire signed [7:0] wt_actv_data7 = wt_actv_data[63:56];

// ================================================================
// Valid and non-zero mask
// ================================================================

wire [7:0] op_out_pvld;

assign op_out_pvld = dat_actv_pvld
                   & wt_actv_pvld
                   & dat_actv_nz
                   & wt_actv_nz;

// ================================================================
// Eight parallel signed multipliers
// ================================================================

wire signed [17:0] mout_0 =
    (wt_actv_data0 * dat_actv_data0)
    & $signed({18{op_out_pvld[0]}});

wire signed [17:0] mout_1 =
    (wt_actv_data1 * dat_actv_data1)
    & $signed({18{op_out_pvld[1]}});

wire signed [17:0] mout_2 =
    (wt_actv_data2 * dat_actv_data2)
    & $signed({18{op_out_pvld[2]}});

wire signed [17:0] mout_3 =
    (wt_actv_data3 * dat_actv_data3)
    & $signed({18{op_out_pvld[3]}});

wire signed [17:0] mout_4 =
    (wt_actv_data4 * dat_actv_data4)
    & $signed({18{op_out_pvld[4]}});

wire signed [17:0] mout_5 =
    (wt_actv_data5 * dat_actv_data5)
    & $signed({18{op_out_pvld[5]}});

wire signed [17:0] mout_6 =
    (wt_actv_data6 * dat_actv_data6)
    & $signed({18{op_out_pvld[6]}});

wire signed [17:0] mout_7 =
    (wt_actv_data7 * dat_actv_data7)
    & $signed({18{op_out_pvld[7]}});

// ================================================================
// Two-stage valid pipeline
// ================================================================

wire pp_pvld_d0;

assign pp_pvld_d0 = dat_actv_pvld[0]
                  & wt_actv_pvld[0];

reg pp_pvld_d0_d1;
reg pp_pvld_d0_d2;

always @(posedge nvdla_core_clk) begin
    pp_pvld_d0_d1 <= pp_pvld_d0;
    pp_pvld_d0_d2 <= pp_pvld_d0_d1;
end

// ================================================================
// Stage 1: Register multiplication results
// ================================================================

reg signed [17:0] prod0_d1;
reg signed [17:0] prod1_d1;
reg signed [17:0] prod2_d1;
reg signed [17:0] prod3_d1;
reg signed [17:0] prod4_d1;
reg signed [17:0] prod5_d1;
reg signed [17:0] prod6_d1;
reg signed [17:0] prod7_d1;

always @(posedge nvdla_core_clk) begin
    if (pp_pvld_d0) begin
        prod0_d1 <= mout_0;
        prod1_d1 <= mout_1;
        prod2_d1 <= mout_2;
        prod3_d1 <= mout_3;
        prod4_d1 <= mout_4;
        prod5_d1 <= mout_5;
        prod6_d1 <= mout_6;
        prod7_d1 <= mout_7;
    end
end

// ================================================================
// Stage 2: Carry-Save Adder Tree
// ================================================================

// 3:2 Compressor
// Sum   = A XOR B XOR C
// Carry = Majority(A,B,C) << 1

function automatic [37:0] compress3;

    input [18:0] a;
    input [18:0] b;
    input [18:0] c;

    reg [18:0] majority;

    begin
        majority = (a & b)
                 | (a & c)
                 | (b & c);

        compress3 = {
            a ^ b ^ c,
            majority[17:0],
            1'b0
        };
    end

endfunction

// ================================================================
// Sign extension: 18 bits -> 19 bits
// ================================================================

wire [18:0] x0 = {prod0_d1[17], prod0_d1};
wire [18:0] x1 = {prod1_d1[17], prod1_d1};
wire [18:0] x2 = {prod2_d1[17], prod2_d1};
wire [18:0] x3 = {prod3_d1[17], prod3_d1};
wire [18:0] x4 = {prod4_d1[17], prod4_d1};
wire [18:0] x5 = {prod5_d1[17], prod5_d1};
wire [18:0] x6 = {prod6_d1[17], prod6_d1};
wire [18:0] x7 = {prod7_d1[17], prod7_d1};

// ================================================================
// CSA intermediate signals
// ================================================================

wire [18:0] s0, c0;
wire [18:0] s1, c1;
wire [18:0] s2, c2;
wire [18:0] s3, c3;
wire [18:0] s4, c4;
wire [18:0] s5, c5;

// ================================================================
// CSA Level 1: 8 -> 6
// ================================================================

assign {s0, c0} = compress3(x0, x1, x2);
assign {s1, c1} = compress3(x3, x4, x5);

// Remaining operands:
// s0, c0, s1, c1, x6, x7

// ================================================================
// CSA Level 2: 6 -> 4
// ================================================================

assign {s2, c2} = compress3(s0, c0, x6);
assign {s3, c3} = compress3(s1, c1, x7);

// Remaining operands:
// s2, c2, s3, c3

// ================================================================
// CSA Level 3: 4 -> 3
// ================================================================

assign {s4, c4} = compress3(s2, c2, s3);

// Remaining operands:
// s4, c4, c3

// ================================================================
// CSA Level 4: 3 -> 2
// ================================================================

assign {s5, c5} = compress3(s4, c4, c3);

// Remaining operands:
// s5, c5

// ================================================================
// Final Carry-Propagate Adder (CPA)
// ================================================================

wire signed [18:0] final_sum;

assign final_sum = $signed(s5) + $signed(c5);

// ================================================================
// Stage 2: Output register
// ================================================================

reg signed [18:0] sum_out_d2;

always @(posedge nvdla_core_clk) begin
    if (pp_pvld_d0_d1) begin
        sum_out_d2 <= final_sum;
    end
end

// ================================================================
// Output assignment
// ================================================================

assign mac_out_data = sum_out_d2;
assign mac_out_pvld = pp_pvld_d0_d2;

endmodule
