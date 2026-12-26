// Drives analogizer_480 with the game's raster (every dot carries its line and
// column) and checks what comes out, for 480i and 480p.
`default_nettype none
`timescale 1ns/1ps
module tb_480 #(
    parameter integer SRC_W = 368, parameter integer SRC_H = 232,
    parameter integer HTOTAL = 513, parameter integer VTOTAL = 260,
    parameter integer V_FIRST = 24, parameter integer SYNC_DELAY = 8,
    parameter bit PROG = 0,
    parameter bit VB_AT_HB = 0               // vblank changes with hblank instead of at the line start
);
    reg clk = 0;
    always #10 clk = ~clk;

    integer div = 0, h = 0, v = SRC_H - 2;
    reg ce = 0, hb = 1, vb = 0;
    reg [23:0] rgb = 0;
    always @(posedge clk) begin
        ce <= 0;
        div <= div == 5 ? 0 : div + 1;
        if (div == 5) begin
            ce <= 1;
            hb <= h >= SRC_W;
            vb <= VB_AT_HB ? ((v >= SRC_H && !(v == VTOTAL - 1 && h >= SRC_W)) || (v == SRC_H - 1 && h >= SRC_W)) : v >= SRC_H;
            // line in R, column in G and B, in the 6 bits that reach the DAC
            rgb <= {6'(v % 64), 2'b0, 6'(h % 64), 2'b0, 6'(h / 64), 2'b0};
            h <= h == HTOTAL - 1 ? 0 : h + 1;
            if (h == HTOTAL - 1) v <= v == VTOTAL - 1 ? 0 : v + 1;
        end
    end

    wire [23:0] q; wire cs, de, valid;
    analogizer_480 #(.SRC_W(SRC_W), .SRC_H(SRC_H), .V_FIRST(V_FIRST), .SYNC_DELAY(SYNC_DELAY)) dut (
        .clk(clk), .ce_pix(ce), .rgb(rgb), .hblank(hb), .vblank(vb), .progressive(PROG),
        .out_rgb(q), .out_csync(cs), .out_de(de), .out_valid(valid));

    integer cyc = 0, last_fall = 0, low = 0, errors = 0, lines = 0, pixels = 0;
    integer x = 0, src = 0, repeat_n = 0, fields = 0, last_vs = 0, halves = 0;
    reg cs_q = 1, de_q = 0, broad_q = 0;
    integer broad_n = 0, frames_seen = 0;
    wire integer ppl = PROG ? 3 : 6;

    always @(posedge clk) begin
        cyc <= cyc + 1;
        cs_q <= cs; de_q <= de;
        if (!cs) low <= low + 1;
        if (cs && !cs_q) begin
            // a broad pulse is much longer than any sync or equalizing pulse
            if (low > 600) begin
                if (!broad_q) begin
                    if (valid && last_vs != 0) begin
                        fields = fields + 1;
                        // field period = one game frame
                        if (fields > 5) begin
                            integer period;
                            period = cyc - last_vs;
                            if (period < HTOTAL*VTOTAL*6 - 1600 || period > HTOTAL*VTOTAL*6 + 1600) begin
                                errors = errors + 1; $display("field period %0d", period);
                            end
                            if (lines != (PROG ? 2*SRC_H : SRC_H)) begin
                                errors = errors + 1; $display("field %0d: %0d active lines", fields, lines);
                            end
                        end
                    end
                    if (fields > 4 && broad_n != 6) begin errors = errors + 1; $display("%0d broad pulses", broad_n); end
                    last_vs <= cyc; lines = 0; broad_n = 1;
                end else broad_n = broad_n + 1;
                broad_q <= 1;
            end else broad_q <= 0;
            low <= 0;
        end

        if (de && !de_q) begin x = 0; src = -1; end
        if (de && valid && fields > 4) begin
            integer line, col;
            line = q[23:18]; col = {q[7:2], q[15:10]};
            if (x == 0) begin
                src = PROG ? lines / 2 : lines;
                lines = lines + 1;
            end
            if (line != src % 64 || col != x / ppl) begin
                errors = errors + 1;
                if (errors < 10) $display("out line %0d x %0d: got line %0d col %0d", lines - 1, x, line, col);
            end
            x = x + 1; pixels = pixels + 1;
        end
        if (!de && de_q && valid && fields > 4 && x != SRC_W * ppl) begin
            errors = errors + 1; if (errors < 10) $display("width %0d", x);
        end
        if (!de && q !== 24'd0) begin errors = errors + 1; if (errors < 10) $display("colour outside DE"); end

        if (fields == 11) begin
            $display("%s %0dx%0d: %0d pixels checked, %0d errors", PROG ? "480p" : "480i", SRC_W, SRC_H, pixels, errors);
            if (errors != 0 || pixels == 0) $fatal(1, "FAIL");
            $finish;
        end
        if (cyc > 16 * HTOTAL * VTOTAL * 6) $fatal(1, "timeout");
    end
endmodule
`default_nettype wire
