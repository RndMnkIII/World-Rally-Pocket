// SPDX-License-Identifier: GPL-3.0-or-later
// NTSC 480i / 480p from the game's 240p raster, without a frame buffer and
// without touching the game's timing.
//
// The output raster (analogizer_timing) is locked to the game's frame: it
// spreads 525 half lines (480i, one field) or 525 lines (480p) over the
// measured duration of one game frame. So the field rate is the game's own
// (native speed) or 59.94 Hz (PLL retuned), with the same logic. A ring of 8
// game lines absorbs the difference between the two line periods.
//
//   480i: each field shows every game line once (the same picture in both).
//   480p: every game line is shown twice.
//
// A game pixel lasts PPL_I clocks in 480i and half that in 480p, so the
// picture is as wide as the game's own 15 kHz one.
`default_nettype none
module analogizer_480 #(
    parameter integer SRC_W      = 368,        // visible dots per game line (<= 512)
    parameter integer SRC_H      = 232,        // visible game lines
    parameter integer PPL_I      = 6,          // clk cycles per game dot in 480i (even)
    parameter integer V_FIRST    = 24,         // first active line of a field
    parameter integer SYNC_DELAY = 8,          // game lines from vblank start to the output's frame start
    parameter integer CENTRE_I   = 1714        // 35.7 us after the sync edge, in clk cycles
)(
    input  wire        clk,
    input  wire        ce_pix,                 // one clk per game dot
    input  wire [23:0] rgb,
    input  wire        hblank,
    input  wire        vblank,

    input  wire        progressive,            // quasi-static: 1 = 480p

    output reg  [23:0] out_rgb = 24'd0,
    output reg         out_csync = 1'b1,       // low = sync
    output reg         out_de = 1'b0,
    output reg         out_valid = 1'b0        // a whole game frame has been measured
);
    // ---------------------------------------------------- game side: write
    reg        hb_q = 1'b1, vb_q = 1'b1, had = 1'b0;
    reg [9:0]  wx = 10'd0;
    reg [8:0]  wl = 9'd0;                      // visible line being written
    reg [8:0]  n = 9'h1FF;                     // line starts since vblank began
    reg        frame_start = 1'b0;
    reg [1:0]  frames = 2'd0;

    wire line_start_in = hb_q & ~hblank;
    wire pix = ce_pix && !hblank && !vblank;
    wire [9:0] wx_now = hb_q ? 10'd0 : wx;

    (* ramstyle = "M10K" *) reg [17:0] ring [0:4095];    // 8 lines x 512, 6 bits a channel

    always @(posedge clk) begin
        frame_start <= 1'b0;
        if (ce_pix) begin
            hb_q <= hblank;
            vb_q <= vblank;
            if (hblank && !hb_q) begin
                if (had) wl <= wl + 9'd1;
                had <= 1'b0;
            end
            if (vblank) wl <= 9'd0;

            if (vblank && !vb_q) n <= 9'd0;
            else if (line_start_in && n != 9'h1FF) begin
                n <= n + 9'd1;
                if (n == 9'(SYNC_DELAY - 1)) begin
                    frame_start <= 1'b1;
                    if (frames != 2'd2) frames <= frames + 2'd1;
                end
            end
        end
        if (pix) begin
            had <= 1'b1;
            wx <= wx_now + 10'd1;
            if (wx_now < 10'(SRC_W))
                ring[{wl[2:0], wx_now[8:0]}] <= {rgb[23:18], rgb[15:10], rgb[7:2]};
        end
    end

    // -------------------------------------------------------- output raster
    localparam [11:0] W_I = 12'(SRC_W * PPL_I);
    localparam [11:0] W_P = 12'(SRC_W * PPL_I / 2);
    localparam [11:0] X_I = 12'(CENTRE_I - SRC_W * PPL_I / 2);
    localparam [11:0] X_P = 12'(CENTRE_I / 2 - SRC_W * PPL_I / 4);

    wire        il = ~progressive;
    wire        v_active, v_pre, de, px_end, hs, vs, cs, field, line_start;
    wire [10:0] al;
    wire [11:0] px;

    analogizer_timing timing (
        .clk(clk), .frame_start(frame_start),
        .il(il), .vesa(1'b0), .ticks(11'd525), .div(4'd1),
        .hs_w(il ? 13'd226 : 13'd113),                 // 4.7 us / 2.35 us
        .eq_w(13'd110),                                // 2.3 us
        .broad_w(il ? 13'd1298 : 13'd1411),            // half line or line, less one sync width
        .vs_first(11'd0), .vs_n(11'd6), .hs_pos(1'b0), .vs_pos(1'b0),
        .de_x(il ? X_I : X_P), .de_w(il ? W_I : W_P),
        .v_first0(il ? 11'(V_FIRST) : 11'(2 * V_FIRST)),
        .v_first1(11'(V_FIRST + 263)),
        .v_n(il ? 11'(SRC_H) : 11'(2 * SRC_H)),
        .field(field), .line_start(line_start), .al(al), .v_active(v_active), .v_pre(v_pre),
        .de(de), .px(px), .px_end(px_end), .hs(hs), .vs(vs), .cs(cs)
    );

    // --------------------------------------------------------- output: read
    wire [3:0] ppl = il ? 4'(PPL_I) : 4'(PPL_I / 2);
    wire [2:0] src_line = il ? al[2:0] : al[3:1];
    reg  [3:0] sub = 4'd0;
    reg  [8:0] col = 9'd0;
    reg [17:0] q = 18'd0;
    reg        de1 = 1'b0, de2 = 1'b0, cs1 = 1'b1;

    always @(posedge clk) begin
        if (!de) begin
            sub <= 4'd0; col <= 9'd0;
        end else if (sub == ppl - 4'd1) begin
            sub <= 4'd0; col <= col + 9'd1;
        end else sub <= sub + 4'd1;

        q <= ring[{src_line, col}];
        // cs leaves the timing one clock after its counters, as de does not
        de1 <= de;  cs1 <= cs;
        de2 <= de1;
        out_rgb   <= de1 ? {q[17:12], q[17:16], q[11:6], q[11:10], q[5:0], q[5:4]} : 24'd0;
        out_de    <= de1;
        out_csync <= cs1;
        if (frame_start) out_valid <= (frames == 2'd2);
    end
endmodule
`default_nettype wire
