// Lint-only behavioural stand-ins for the Intel primitives the shell uses.
`timescale 1ns/1ps
// Port lists match the instantiations; behaviour is just enough to elaborate.
// Never part of a Quartus build.
/* verilator lint_off UNUSEDSIGNAL */
/* verilator lint_off UNUSEDPARAM */
/* verilator lint_off UNDRIVEN */
module altera_pll #(
    parameter fractional_vco_multiplier = "false",
    parameter reference_clock_frequency = "",
    parameter operation_mode = "",
    parameter number_of_clocks = 1,
    parameter output_clock_frequency0 = "", parameter phase_shift0 = "", parameter duty_cycle0 = 50,
    parameter output_clock_frequency1 = "", parameter phase_shift1 = "", parameter duty_cycle1 = 50,
    parameter output_clock_frequency2 = "", parameter phase_shift2 = "", parameter duty_cycle2 = 50,
    parameter output_clock_frequency3 = "", parameter phase_shift3 = "", parameter duty_cycle3 = 50,
    parameter output_clock_frequency4 = "", parameter phase_shift4 = "", parameter duty_cycle4 = 50,
    parameter output_clock_frequency5 = "", parameter phase_shift5 = "", parameter duty_cycle5 = 50,
    parameter output_clock_frequency6 = "", parameter phase_shift6 = "", parameter duty_cycle6 = 50,
    parameter output_clock_frequency7 = "", parameter phase_shift7 = "", parameter duty_cycle7 = 50,
    parameter output_clock_frequency8 = "", parameter phase_shift8 = "", parameter duty_cycle8 = 50,
    parameter output_clock_frequency9 = "", parameter phase_shift9 = "", parameter duty_cycle9 = 50,
    parameter output_clock_frequency10 = "", parameter phase_shift10 = "", parameter duty_cycle10 = 50,
    parameter output_clock_frequency11 = "", parameter phase_shift11 = "", parameter duty_cycle11 = 50,
    parameter output_clock_frequency12 = "", parameter phase_shift12 = "", parameter duty_cycle12 = 50,
    parameter output_clock_frequency13 = "", parameter phase_shift13 = "", parameter duty_cycle13 = 50,
    parameter output_clock_frequency14 = "", parameter phase_shift14 = "", parameter duty_cycle14 = 50,
    parameter output_clock_frequency15 = "", parameter phase_shift15 = "", parameter duty_cycle15 = 50,
    parameter output_clock_frequency16 = "", parameter phase_shift16 = "", parameter duty_cycle16 = 50,
    parameter output_clock_frequency17 = "", parameter phase_shift17 = "", parameter duty_cycle17 = 50,
    parameter pll_type = "", parameter pll_subtype = "",
    parameter pll_fractional_cout = 0, parameter pll_dsm_out_sel = "",
    parameter m_cnt_hi_div = 0, parameter m_cnt_lo_div = 0, parameter n_cnt_hi_div = 0, parameter n_cnt_lo_div = 0,
    parameter m_cnt_bypass_en = "", parameter n_cnt_bypass_en = "",
    parameter m_cnt_odd_div_duty_en = "", parameter n_cnt_odd_div_duty_en = "",
    parameter c_cnt_hi_div0 = 0, parameter c_cnt_lo_div0 = 0, parameter c_cnt_prst0 = 0, parameter c_cnt_ph_mux_prst0 = 0,
    parameter c_cnt_in_src0 = "", parameter c_cnt_bypass_en0 = "", parameter c_cnt_odd_div_duty_en0 = "",
    parameter c_cnt_hi_div1 = 0, parameter c_cnt_lo_div1 = 0, parameter c_cnt_prst1 = 0, parameter c_cnt_ph_mux_prst1 = 0,
    parameter c_cnt_in_src1 = "", parameter c_cnt_bypass_en1 = "", parameter c_cnt_odd_div_duty_en1 = "",
    parameter c_cnt_hi_div2 = 0, parameter c_cnt_lo_div2 = 0, parameter c_cnt_prst2 = 0, parameter c_cnt_ph_mux_prst2 = 0,
    parameter c_cnt_in_src2 = "", parameter c_cnt_bypass_en2 = "", parameter c_cnt_odd_div_duty_en2 = "",
    parameter c_cnt_hi_div3 = 0, parameter c_cnt_lo_div3 = 0, parameter c_cnt_prst3 = 0, parameter c_cnt_ph_mux_prst3 = 0,
    parameter c_cnt_in_src3 = "", parameter c_cnt_bypass_en3 = "", parameter c_cnt_odd_div_duty_en3 = "",
    parameter c_cnt_hi_div4 = 0, parameter c_cnt_lo_div4 = 0, parameter c_cnt_prst4 = 0, parameter c_cnt_ph_mux_prst4 = 0,
    parameter c_cnt_in_src4 = "", parameter c_cnt_bypass_en4 = "", parameter c_cnt_odd_div_duty_en4 = "",
    parameter c_cnt_hi_div5 = 0, parameter c_cnt_lo_div5 = 0, parameter c_cnt_prst5 = 0, parameter c_cnt_ph_mux_prst5 = 0,
    parameter c_cnt_in_src5 = "", parameter c_cnt_bypass_en5 = "", parameter c_cnt_odd_div_duty_en5 = "",
    parameter c_cnt_hi_div6 = 0, parameter c_cnt_lo_div6 = 0, parameter c_cnt_prst6 = 0, parameter c_cnt_ph_mux_prst6 = 0,
    parameter c_cnt_in_src6 = "", parameter c_cnt_bypass_en6 = "", parameter c_cnt_odd_div_duty_en6 = "",
    parameter c_cnt_hi_div7 = 0, parameter c_cnt_lo_div7 = 0, parameter c_cnt_prst7 = 0, parameter c_cnt_ph_mux_prst7 = 0,
    parameter c_cnt_in_src7 = "", parameter c_cnt_bypass_en7 = "", parameter c_cnt_odd_div_duty_en7 = "",
    parameter c_cnt_hi_div8 = 0, parameter c_cnt_lo_div8 = 0, parameter c_cnt_prst8 = 0, parameter c_cnt_ph_mux_prst8 = 0,
    parameter c_cnt_in_src8 = "", parameter c_cnt_bypass_en8 = "", parameter c_cnt_odd_div_duty_en8 = "",
    parameter c_cnt_hi_div9 = 0, parameter c_cnt_lo_div9 = 0, parameter c_cnt_prst9 = 0, parameter c_cnt_ph_mux_prst9 = 0,
    parameter c_cnt_in_src9 = "", parameter c_cnt_bypass_en9 = "", parameter c_cnt_odd_div_duty_en9 = "",
    parameter c_cnt_hi_div10 = 0, parameter c_cnt_lo_div10 = 0, parameter c_cnt_prst10 = 0, parameter c_cnt_ph_mux_prst10 = 0,
    parameter c_cnt_in_src10 = "", parameter c_cnt_bypass_en10 = "", parameter c_cnt_odd_div_duty_en10 = "",
    parameter c_cnt_hi_div11 = 0, parameter c_cnt_lo_div11 = 0, parameter c_cnt_prst11 = 0, parameter c_cnt_ph_mux_prst11 = 0,
    parameter c_cnt_in_src11 = "", parameter c_cnt_bypass_en11 = "", parameter c_cnt_odd_div_duty_en11 = "",
    parameter c_cnt_hi_div12 = 0, parameter c_cnt_lo_div12 = 0, parameter c_cnt_prst12 = 0, parameter c_cnt_ph_mux_prst12 = 0,
    parameter c_cnt_in_src12 = "", parameter c_cnt_bypass_en12 = "", parameter c_cnt_odd_div_duty_en12 = "",
    parameter c_cnt_hi_div13 = 0, parameter c_cnt_lo_div13 = 0, parameter c_cnt_prst13 = 0, parameter c_cnt_ph_mux_prst13 = 0,
    parameter c_cnt_in_src13 = "", parameter c_cnt_bypass_en13 = "", parameter c_cnt_odd_div_duty_en13 = "",
    parameter c_cnt_hi_div14 = 0, parameter c_cnt_lo_div14 = 0, parameter c_cnt_prst14 = 0, parameter c_cnt_ph_mux_prst14 = 0,
    parameter c_cnt_in_src14 = "", parameter c_cnt_bypass_en14 = "", parameter c_cnt_odd_div_duty_en14 = "",
    parameter c_cnt_hi_div15 = 0, parameter c_cnt_lo_div15 = 0, parameter c_cnt_prst15 = 0, parameter c_cnt_ph_mux_prst15 = 0,
    parameter c_cnt_in_src15 = "", parameter c_cnt_bypass_en15 = "", parameter c_cnt_odd_div_duty_en15 = "",
    parameter c_cnt_hi_div16 = 0, parameter c_cnt_lo_div16 = 0, parameter c_cnt_prst16 = 0, parameter c_cnt_ph_mux_prst16 = 0,
    parameter c_cnt_in_src16 = "", parameter c_cnt_bypass_en16 = "", parameter c_cnt_odd_div_duty_en16 = "",
    parameter c_cnt_hi_div17 = 0, parameter c_cnt_lo_div17 = 0, parameter c_cnt_prst17 = 0, parameter c_cnt_ph_mux_prst17 = 0,
    parameter c_cnt_in_src17 = "", parameter c_cnt_bypass_en17 = "", parameter c_cnt_odd_div_duty_en17 = "",
    parameter pll_vco_div = 0, parameter pll_cp_current = 0, parameter pll_bwctrl = 0,
    parameter pll_output_clk_frequency = "", parameter pll_fractional_division = "",
    parameter mimic_fbclk_type = "", parameter pll_fbclk_mux_1 = "", parameter pll_fbclk_mux_2 = "",
    parameter pll_m_cnt_in_src = "", parameter pll_slf_rst = ""
)(
    input  wire rst,
    output wire [number_of_clocks-1:0] outclk,
    output wire locked,
    output wire fboutclk,
    input  wire fbclk,
    input  wire refclk,
    input  wire [63:0] reconfig_to_pll,
    output wire [63:0] reconfig_from_pll
);
    assign reconfig_from_pll = 64'd0;
    assign outclk = {number_of_clocks{refclk}};
    assign locked = 1'b1;
    assign fboutclk = 1'b0;
endmodule

module altddio_out #(
    parameter extend_oe_disable = "", parameter intended_device_family = "",
    parameter invert_output = "", parameter lpm_hint = "", parameter lpm_type = "",
    parameter oe_reg = "", parameter power_up_high = "", parameter width = 1
)(
    input  wire [width-1:0] datain_h, datain_l,
    input  wire outclock, aclr, aset, oe, outclocken, sclr, sset,
    output wire oe_out,
    output wire [width-1:0] dataout
);
    assign dataout = outclock ? datain_h : datain_l;
    assign oe_out = oe;
endmodule

module dcfifo #(
    parameter clocks_are_synchronized = "", parameter intended_device_family = "",
    parameter lpm_numwords = 4, parameter lpm_showahead = "", parameter lpm_type = "",
    parameter lpm_width = 1, parameter lpm_widthu = 2, parameter overflow_checking = "",
    parameter rdsync_delaypipe = 5, parameter underflow_checking = "", parameter use_eab = "",
    parameter wrsync_delaypipe = 5
)(
    input  wire [lpm_width-1:0] data,
    input  wire rdclk, rdreq, wrclk, wrreq, aclr,
    output reg  [lpm_width-1:0] q,
    output wire rdempty, rdfull, wrempty, wrfull, eccstatus,
    output wire [lpm_widthu-1:0] rdusedw, wrusedw
);
    assign rdempty = 1'b1;
    always @(posedge rdclk) if (rdreq) q <= data;
endmodule

// apf/mf_datatable.v wraps altsyncram; stand in for the wrapper itself.
module mf_datatable (
    input  wire [7:0]  address_a, address_b,
    input  wire        clock_a, clock_b,
    input  wire [31:0] data_a, data_b,
    input  wire        wren_a, wren_b,
    output reg  [31:0] q_a, q_b
);
    reg [31:0] mem [256];
    always @(posedge clock_a) begin if (wren_a) mem[address_a] <= data_a; q_a <= mem[address_a]; end
    always @(posedge clock_b) begin if (wren_b) mem[address_b] <= data_b; q_b <= mem[address_b]; end
endmodule

// core/pll_cfg wraps altera_pll_reconfig; stand in for the wrapper.
module pll_cfg (
    input  wire        mgmt_clk, mgmt_reset,
    output wire        mgmt_waitrequest,
    input  wire        mgmt_read, mgmt_write,
    output wire [31:0] mgmt_readdata,
    input  wire [5:0]  mgmt_address,
    input  wire [31:0] mgmt_writedata,
    output wire [63:0] reconfig_to_pll,
    input  wire [63:0] reconfig_from_pll
);
    assign mgmt_waitrequest = 1'b0;
    assign mgmt_readdata = 32'd0;
    assign reconfig_to_pll = 64'd0;
endmodule
