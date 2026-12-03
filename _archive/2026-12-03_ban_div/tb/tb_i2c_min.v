// Self-checking testbench for the minimal core: V-01..V-16.
// Uses only the ports (APB + bus), so it runs on the RTL and on the netlist.
// Two masters (dut0, dut1) and one target share the bus; dut1 is enabled only
// for the multi-master tests. The protocol checker watches the bus wires
// (UM10204 Table 11 minimums) whenever it is enabled.
`timescale 1ns/1ps
module tb_i2c_min;
    localparam CTRL = 8'h00, DIV = 8'h04, TOUT = 8'h08, DATA = 8'h0C, CMD = 8'h10;
    localparam [5:0] STA = 6'd1, STO = 6'd2, WR = 6'd4, RD = 6'd8, NACK = 6'd16, REC = 6'd32;
    localparam B_BUSY = 0, B_RXNACK = 1, B_ARB = 2, B_TOUT = 3, B_STUCK = 4, B_RECF = 5,
               B_OWN = 6, B_BBUSY = 7, B_SCL = 8, B_SDA = 9;
    localparam [6:0]  SADDR = 7'h08;                 // BQ76952 default address
    localparam [15:0] SM = 16'd250, FM = 16'd65;     // DIV at 50 MHz
    parameter TR = 300;                              // bus rise time (ns)

    reg pclk = 1'b0;
    always #10 pclk = ~pclk;
    reg presetn = 1'b0;

    wire        psel0, penable0, pwrite0, psel1, penable1, pwrite1;
    wire [7:0]  paddr0, paddr1;
    wire [31:0] pwdata0, pwdata1, prdata0, prdata1;
    /* verilator lint_off UNUSEDSIGNAL */
    wire        pready0, pslverr0, pready1, pslverr1;
    /* verilator lint_on UNUSEDSIGNAL */

    // open-drain bus: TR rise (pull-up RC), 10 ns fall
    wire m0_scl_oe, m0_sda_oe, m1_scl_oe, m1_sda_oe, s_scl_oe, s_sda_oe;
    reg  tb_scl_low = 1'b0, tb_sda_low = 1'b0;      // faults on the wire
    reg  g_scl = 1'b0, g_sda = 1'b0;                // spikes at dut0's pins only
    wire #(TR, 10) scl = ~(m0_scl_oe | m1_scl_oe | s_scl_oe | tb_scl_low);
    wire #(TR, 10) sda = ~(m0_sda_oe | m1_sda_oe | s_sda_oe | tb_sda_low);

    apb_bfm m0 (.pclk(pclk), .psel(psel0), .penable(penable0), .pwrite(pwrite0),
                .paddr(paddr0), .pwdata(pwdata0), .prdata(prdata0));
    apb_bfm m1 (.pclk(pclk), .psel(psel1), .penable(penable1), .pwrite(pwrite1),
                .paddr(paddr1), .pwdata(pwdata1), .prdata(prdata1));

    i2c_master_top dut0 (
        .pclk(pclk), .presetn(presetn),
        .psel(psel0), .penable(penable0), .pwrite(pwrite0), .paddr(paddr0), .pwdata(pwdata0),
        .prdata(prdata0), .pready(pready0), .pslverr(pslverr0),
        .scl_i(scl ^ g_scl), .sda_i(sda ^ g_sda), .scl_oe(m0_scl_oe), .sda_oe(m0_sda_oe)
    );
    i2c_master_top dut1 (
        .pclk(pclk), .presetn(presetn),
        .psel(psel1), .penable(penable1), .pwrite(pwrite1), .paddr(paddr1), .pwdata(pwdata1),
        .prdata(prdata1), .pready(pready1), .pslverr(pslverr1),
        .scl_i(scl), .sda_i(sda), .scl_oe(m1_scl_oe), .sda_oe(m1_sda_oe)
    );
    i2c_target_model #(.SADDR(SADDR)) tgt (.scl(scl), .sda(sda), .scl_oe(s_scl_oe), .sda_oe(s_sda_oe));
    i2c_protocol_checker chk (.scl(scl), .sda(sda));

    // ---- bookkeeping ---------------------------------------------------------
    integer    errors = 0, ntests = 0, fails_before, nscl = 0, n0, i;
    reg [31:0] st, st0, st1, r;
    reg [15:0] v;
    reg        m1_drove = 1'b0;
    realtime   t0, t_m0_stop, t_m1, tp_last = 0, tp_min = 1e9;

    always @(negedge scl) begin
        nscl = nscl + 1;
        if ($realtime - tp_last < tp_min) tp_min = $realtime - tp_last;
        tp_last = $realtime;
    end
    always @(posedge m1_sda_oe) m1_drove = 1'b1;

    wire released0 = !m0_scl_oe && !m0_sda_oe;

    task check(input cond, input [8*72-1:0] msg);
        if (!cond) begin
            errors = errors + 1;
            $display("  [FAIL] %0t ns: %0s", $realtime, msg);
        end
    endtask

    task begin_test(input [8*64-1:0] name);
        begin
            ntests = ntests + 1;
            fails_before = errors;
            $display("%0s", name);
        end
    endtask

    task end_test;
        $display("  %0s", (errors == fails_before) ? "PASS" : "FAIL");
    endtask

    task reset_all;
        begin
            presetn = 1'b0;
            #1000;
            @(posedge pclk) presetn <= 1'b1;
            repeat (5) @(posedge pclk);
        end
    endtask

    // write pointer + two data bytes, ACK expected everywhere
    task write2(input [6:0] a, input [7:0] ptr, input [7:0] d0, input [7:0] d1);
        begin
            m0.run(STA | WR, {a, 1'b0}, st); check(!st[B_RXNACK] && st[B_OWN], "address ACK");
            m0.run(WR, ptr, st);             check(!st[B_RXNACK], "pointer ACK");
            m0.run(WR, d0, st);              check(!st[B_RXNACK], "data ACK");
            m0.run(WR | STO, d1, st);        check(!st[B_RXNACK], "data ACK");
            check(!st[B_OWN] && released0, "bus released after STOP");
        end
    endtask

    // write pointer, repeated START, read two bytes (low byte first)
    task read2(input [6:0] a, input [7:0] ptr, output [15:0] val);
        begin
            m0.run(STA | WR, {a, 1'b0}, st); check(!st[B_RXNACK], "address ACK");
            m0.run(WR, ptr, st);             check(!st[B_RXNACK], "pointer ACK");
            m0.run(STA | WR, {a, 1'b1}, st); check(!st[B_RXNACK], "address ACK after Sr");
            m0.run(RD, 8'd0, st);            m0.rd(DATA, r); val[7:0] = r[7:0];
            m0.run(RD | NACK | STO, 8'd0, st); m0.rd(DATA, r); val[15:8] = r[7:0];
            check(!st[B_OWN] && released0, "bus released after STOP");
        end
    endtask

    // ---- tests ---------------------------------------------------------------
    initial begin
        $display("tb_i2c_min: minimal I2C master, V-01..V-16");
        reset_all;

        begin_test("V-01 reset values, bus released");
        m0.rd(CTRL, r); check(r == 32'd0, "CTRL reset");
        m0.rd(DIV, r);  check(r == 32'd250, "DIV reset");
        m0.rd(TOUT, r); check(r == 32'd25000, "TOUT reset");
        #2000;
        m0.rd(CMD, r);  check(!r[B_BUSY] && !r[B_OWN] && r[B_SCL] && r[B_SDA], "STATUS reset");
        check(released0 && !m1_scl_oe && !m1_sda_oe, "both masters release the bus");
        end_test;

        m0.setup(SM, 24'd25000);
        chk.fm = 1'b0; chk.enable = 1'b1;
        #20000;

        begin_test("V-02 write: START, address, pointer, 2 bytes, STOP");
        write2(SADDR, 8'h20, 8'hA5, 8'h5A);
        check(tgt.mem[8'h20] == 8'hA5 && tgt.mem[8'h21] == 8'h5A, "target memory");
        end_test;

        begin_test("V-03 read with repeated START (BQ76952 cell 1 voltage)");
        tgt.mem[8'h14] = 8'h34; tgt.mem[8'h15] = 8'h0E;
        read2(SADDR, 8'h14, v);
        check(v == 16'h0E34, "read value");
        $display("  cell 1 = %0d mV", v);
        end_test;

        begin_test("V-04 address NACK: flag, core keeps the bus until STO");
        tgt.absent = 1'b1;
        m0.run(STA | WR, {SADDR, 1'b0}, st);
        check(st[B_RXNACK] && st[B_OWN], "RX_NACK set, bus still owned");
        m0.run(STO, 8'd0, st);
        check(!st[B_OWN] && released0, "STO releases the bus");
        tgt.absent = 1'b0;
        end_test;

        begin_test("V-05 data NACK");
        tgt.nack_at = 2;
        m0.run(STA | WR, {SADDR, 1'b0}, st); check(!st[B_RXNACK], "address ACK");
        m0.run(WR, 8'h20, st);               check(!st[B_RXNACK], "pointer ACK");
        m0.run(WR, 8'h11, st);               check(st[B_RXNACK], "data byte NACKed");
        m0.run(STO, 8'd0, st);               check(!st[B_OWN] && released0, "STO");
        tgt.nack_at = 0;
        end_test;

        begin_test("V-06 Fast-mode: DIV = 65, write and read");
        m0.setup(FM, 24'd25000); chk.fm = 1'b1; #20000;
        tp_min = 1e9;
        write2(SADDR, 8'h40, 8'h11, 8'h22);
        read2(SADDR, 8'h40, v);
        check(v == 16'h2211, "read value");
        $display("  fastest SCL period %0.0f ns = %0.0f kHz", tp_min, 1e6 / tp_min);
        check(1e6 / tp_min > 300.0 && 1e6 / tp_min <= 400.0, "f_SCL in 300..400 kHz");
        m0.setup(SM, 24'd25000); chk.fm = 1'b0; #20000;
        end_test;

        begin_test("V-07 clock stretching 50 us after each ACK");
        tgt.stretch_ns = 50000;
        tgt.mem[8'h14] = 8'h77; tgt.mem[8'h15] = 8'h0D;
        read2(SADDR, 8'h14, v);
        check(v == 16'h0D77, "read value");
        tgt.stretch_ns = 0;
        end_test;

        begin_test("V-08 stretch 3 ms > TOUT 1 ms: TIMEOUT, bus released");
        m0.setup(SM, 24'd1000); #20000;
        tgt.stretch_ns = 3000000;
        m0.run(STA | WR, {SADDR, 1'b0}, st); check(!st[B_RXNACK], "address ACK");
        t0 = $realtime;
        m0.run(WR, 8'h20, st);
        check(st[B_TOUT] && !st[B_OWN] && released0, "TIMEOUT, bus released");
        $display("  command ended after %0.0f us", ($realtime - t0) / 1000.0);
        check($realtime - t0 < 1100000, "ended within TOUT + 100 us");
        #3000000;
        tgt.stretch_ns = 0;
        #100000;
        write2(SADDR, 8'h22, 8'h01, 8'h02);
        check(tgt.mem[8'h22] == 8'h01, "next transfer works");
        end_test;

        begin_test("V-09 40 ns spikes on SCL and SDA pins");
        fork
            write2(SADDR, 8'h24, 8'hC3, 8'h3C);
            for (i = 0; i < 60; i = i + 1) begin
                #(3700 + 97 * i) g_scl = 1'b1; #40 g_scl = 1'b0;
                #1900 g_sda = 1'b1; #40 g_sda = 1'b0;
            end
        join
        check(tgt.mem[8'h24] == 8'hC3 && tgt.mem[8'h25] == 8'h3C, "target memory");
        end_test;

        begin_test("V-10 AN-686: reset while target sends 0, BUS_STUCK, RECOVER");
        tgt.mem[8'h30] = 8'h00;
        m0.run(STA | WR, {SADDR, 1'b0}, st);
        m0.run(WR, 8'h30, st);
        m0.run(STA | WR, {SADDR, 1'b1}, st);
        m0.wr(CMD, {26'd0, RD});
        #35000;
        chk.enable = 1'b0;
        reset_all;
        #2000;
        check(sda === 1'b0 && scl === 1'b1, "target holds SDA low after the reset");
        m0.setup(SM, 24'd1000);
        m0.run(STA | WR, {SADDR, 1'b0}, st);
        check(st[B_STUCK] && !st[B_TOUT] && !st[B_OWN] && released0, "BUS_STUCK, nothing sent");
        chk.enable = 1'b1;
        n0 = nscl;
        m0.run(REC, 8'd0, st);
        check(!st[B_RECF] && !st[B_TOUT] && released0, "recovery succeeded");
        check(scl === 1'b1 && sda === 1'b1, "bus idle");
        $display("  recovery used %0d SCL pulses", nscl - n0);
        tgt.mem[8'h14] = 8'h34; tgt.mem[8'h15] = 8'h0E;
        read2(SADDR, 8'h14, v);
        check(v == 16'h0E34, "next read works");
        end_test;

        begin_test("V-11 SDA held low for ever: 9 pulses, REC_FAIL");
        tb_sda_low = 1'b1;              // SDA falls while SCL is high: the checker sees a
        #10000;                         // START, so wait past its tHD;STA before pulsing
        n0 = nscl;
        m0.run(REC, 8'd0, st);
        check(st[B_RECF] && !st[B_TOUT] && released0, "REC_FAIL, bus released");
        check(nscl - n0 == 9, "exactly 9 pulses");
        tb_sda_low = 1'b0;
        #100000;
        end_test;

        begin_test("V-12 SCL held low for ever: TIMEOUT for START and RECOVER");
        chk.enable = 1'b0;
        tb_scl_low = 1'b1;
        #2000;
        m0.run(STA | WR, {SADDR, 1'b0}, st);
        check(st[B_TOUT] && !st[B_STUCK] && released0, "START: TIMEOUT");
        m0.run(REC, 8'd0, st);
        check(st[B_TOUT] && released0, "RECOVER: TIMEOUT");
        tb_scl_low = 1'b0;
        #100000;
        chk.enable = 1'b1;
        end_test;

        begin_test("V-13 arbitration: two masters start together, different speeds");
        m0.setup(SM, 24'd25000);
        m1.setup(16'd270, 24'd25000);
        #100000;
        m1_drove = 1'b0;
        fork
            m0.run(STA | WR, {SADDR, 1'b0}, st0);
            m1.run(STA | WR, {7'h0A, 1'b0}, st1);
        join
        check(m1_drove, "dut1 really drove SDA (simultaneous start)");
        check(st1[B_ARB] && !st1[B_OWN], "dut1: ARB_LOST, gave up the bus");
        check(!st0[B_ARB] && !st0[B_RXNACK] && st0[B_OWN], "dut0: won, address ACK");
        m0.run(WR, 8'h50, st);
        m0.run(WR | STO, 8'h77, st);
        check(tgt.mem[8'h50] == 8'h77, "winner's data written");
        m1.run(STA | WR, {7'h0A, 1'b0}, st1);
        check(!st1[B_ARB] && st1[B_RXNACK], "dut1 retry: no target at 0x0A, NACK");
        m1.run(STO, 8'd0, st1);
        check(!st1[B_OWN], "dut1 STOP");
        end_test;

        begin_test("V-14 bus busy: dut1 waits for the STOP of a slower dut0");
        // dut0 at 50 kHz: its SCL high phases (SDA high) last longer than dut1's
        // DIV, so only the START/STOP busy flag keeps dut1 from starting early
        m0.setup(16'd500, 24'd25000);
        tgt.stretch_ns = 100000;
        fork
            begin
                write2(SADDR, 8'h60, 8'hC3, 8'h3C);
                t_m0_stop = $realtime;
            end
            begin
                #30000;
                m1.run(STA | WR, {SADDR, 1'b0}, st1);
                t_m1 = $realtime;
                check(!st1[B_ARB] && !st1[B_RXNACK], "dut1: address ACK, no collision");
                m1.run(WR, 8'h62, st1);
                m1.run(WR | STO, 8'h99, st1);
            end
        join
        check(t_m1 > t_m0_stop, "dut1 started after dut0's STOP");
        check(tgt.mem[8'h60] == 8'hC3 && tgt.mem[8'h61] == 8'h3C && tgt.mem[8'h62] == 8'h99,
              "both transfers in target memory");
        tgt.stretch_ns = 0;
        m1.wr(CTRL, 32'd0);
        m0.setup(SM, 24'd25000);
        end_test;

        begin_test("V-15 ignored commands: EN = 0, no bus, illegal bits, while busy");
        n0 = nscl;
        m0.wr(CTRL, 32'd0);
        m0.run(STA | WR, {SADDR, 1'b0}, st); check(!st[B_BUSY] && !st[B_OWN], "EN = 0");
        m0.wr(CTRL, 32'd1);
        m0.run(WR, 8'h00, st);          check(!st[B_OWN], "WR without the bus");
        m0.run(STA, 8'd0, st);          check(!st[B_OWN], "STA without WR");
        m0.run(STO, 8'd0, st);          check(!st[B_OWN], "STO without the bus");
        m0.run(REC | STA, 8'd0, st);    check(!st[B_OWN], "RECOVER with other bits");
        m0.run(WR | RD, 8'd0, st);      check(!st[B_OWN], "WR and RD together");
        #2000;
        check(nscl == n0, "no SCL edge for ignored commands");
        m0.wr(DATA, {24'd0, SADDR, 1'b0});
        m0.wr(CMD, {26'd0, STA | WR});
        m0.wr(CMD, {26'd0, STO});       // ignored: busy
        m0.wr(DIV, 32'd100);            // ignored: busy
        m0.rd(CMD, st);
        while (st[B_BUSY]) begin #1000; m0.rd(CMD, st); end
        check(st[B_OWN], "STO written while busy was ignored");
        m0.rd(DIV, r);                  check(r == 32'd250, "DIV write while busy ignored");
        m0.run(STO, 8'd0, st);          check(!st[B_OWN] && released0, "STO");
        end_test;

        begin_test("V-16 EN = 0 in the middle of a byte releases the bus");
        m0.run(STA | WR, {SADDR, 1'b0}, st);
        m0.wr(DATA, 32'h20);
        m0.wr(CMD, {26'd0, WR});
        #25000;
        chk.enable = 1'b0;
        m0.wr(CTRL, 32'd0);
        #200;
        check(released0, "lines released at once");
        m0.rd(CMD, st);                 check(!st[B_BUSY] && !st[B_OWN], "idle");
        m0.wr(CTRL, 32'd1);
        #100000;
        chk.enable = 1'b1;
        write2(SADDR, 8'h26, 8'h5A, 8'hA5);
        check(tgt.mem[8'h26] == 8'h5A, "next transfer works");
        end_test;

        // ---- summary -------------------------------------------------------------
        errors = errors + chk.errors + m0.hangs + m1.hangs;
        $display("----------------------------------------------------------------");
        $display("protocol checker violations: %0d, hung commands: %0d", chk.errors,
                 m0.hangs + m1.hangs);
        if (errors == 0) $display("ALL %0d TESTS PASS", ntests);
        else             $display("FAILED: %0d error(s)", errors);
        $finish;
    end

    initial begin
        #2_000_000_000;
        $display("GLOBAL TIMEOUT");
        $finish;
    end
endmodule
