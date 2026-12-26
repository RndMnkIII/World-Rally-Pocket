// SPDX-License-Identifier: GPL-3.0-or-later
// Moves the core PLL between its native and its NTSC-exact VCO frequency by
// rewriting ONLY the fractional part K of the feedback multiplier. M, N, the
// output counters and their phases are never touched, so every clock keeps
// its ratio to the others (and the SDRAM clock its 180 degrees); the PLL
// slews to the new frequency.
//
// altera_pll_reconfig registers: 0 mode (0 = waitrequest), 7 M fraction,
// 2 start.
`default_nettype none
module pll_retune #(
    parameter [31:0] K_NATIVE = 32'd0,
    parameter [31:0] K_NTSC   = 32'd0,
    parameter [19:0] SETTLE   = 20'd742500      // 10 ms at 74.25 MHz
)(
    input  wire        clk,                     // clk_74a, never retuned
    input  wire        locked,                  // PLL lock (asynchronous)
    input  wire        want_ntsc,               // asynchronous, quasi-static

    output reg         locked_latched = 1'b0,   // set at the first lock, never cleared

    input  wire        mgmt_waitrequest,
    output reg         mgmt_write = 1'b0,
    output reg  [5:0]  mgmt_address = 6'd0,
    output reg  [31:0] mgmt_writedata = 32'd0
);
    wire locked_s, want_s;
    synch_3 s_l (.i(locked),    .o(locked_s), .clk(clk), .rise(), .fall());
    synch_3 s_w (.i(want_ntsc), .o(want_s),   .clk(clk), .rise(), .fall());

    localparam [2:0] S_BOOT = 3'd0, S_IDLE = 3'd1, S_MODE = 3'd2, S_K = 3'd3,
                     S_START = 3'd4, S_WAIT = 3'd5;
    reg [2:0]  st = S_BOOT;
    reg [19:0] t = 20'd0;
    reg        applied = 1'b0;                  // the static configuration is the native one
    reg        target = 1'b0;

    // a write is taken on a clock with waitrequest low
    wire taken = mgmt_write && !mgmt_waitrequest;

    always @(posedge clk) begin
        case (st)
            // the lock must hold for SETTLE before anything depends on it
            S_BOOT: begin
                t <= locked_s ? t + 20'd1 : 20'd0;
                if (t == SETTLE) begin locked_latched <= 1'b1; t <= 20'd0; st <= S_IDLE; end
            end
            // a new setting must be steady for SETTLE
            S_IDLE: begin
                if (want_s == applied) t <= 20'd0;
                else if (t != SETTLE) t <= t + 20'd1;
                else if (!mgmt_waitrequest) begin
                    target <= want_s;
                    mgmt_address <= 6'd0; mgmt_writedata <= 32'd0; mgmt_write <= 1'b1;
                    st <= S_MODE;
                end
            end
            S_MODE: if (taken) begin
                mgmt_address <= 6'd7; mgmt_writedata <= target ? K_NTSC : K_NATIVE;
                st <= S_K;
            end
            S_K: if (taken) begin
                mgmt_address <= 6'd2; mgmt_writedata <= 32'd1;
                st <= S_START;
            end
            S_START: if (taken) begin
                mgmt_write <= 1'b0; applied <= target; t <= 20'd0; st <= S_WAIT;
            end
            S_WAIT: begin
                if (t != SETTLE) t <= t + 20'd1;
                else if (!mgmt_waitrequest) begin t <= 20'd0; st <= S_IDLE; end
            end
            default: st <= S_IDLE;
        endcase
    end
endmodule
`default_nettype wire
