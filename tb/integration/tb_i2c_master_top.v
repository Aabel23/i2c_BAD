// Self-checking testbench for the I2C master core: TC-01..TC-18 of the draft spec,
// plus TC-19 (a master waits for another master's STOP), TC-20 (the CPU goes
// quiet while the core holds the bus), TC-21 (commands and register corners not
// used elsewhere) and TC-22 (arbitration lost at a repeated START and at a STOP).
// Uses only the ports (APB + bus), so it runs on the RTL and on the netlist.
// Two masters (dut0, dut1) and one target share the bus; dut1 is enabled only
// for the multi-master tests. The protocol checker watches the bus wires
// (minimum times of the I2C standard) whenever it is enabled, and the BFM checks
// every command against the end-of-command contract (TC-18).
`timescale 1ns/1ps
module tb_i2c_master_top;
    localparam CTRL = 8'h00, PRESC = 8'h04, TOUT = 8'h08, TXD = 8'h0C, RXD = 8'h10,
               CMD = 8'h14, STAT = 8'h18, FLAGS = 8'h1C, INTEN = 8'h20, VER = 8'h24;
    localparam [5:0] STA = 6'd1, STO = 6'd2, WR = 6'd4, RD = 6'd8, NACK = 6'd16, REC = 6'd32;
    // FLAGS bits
    localparam F_DONE = 0, F_NACK = 1, F_ARB = 2, F_TOUT = 3, F_STUCK = 4, F_RDONE = 5,
               F_RFAIL = 6, F_REJ = 7;
    // STATUS bits
    localparam S_BUSY = 0, S_BBUSY = 1, S_RXNACK = 2, S_SCL = 3, S_SDA = 4;
    localparam [6:0]  SADDR = 7'h08;                 // BQ76952 default address
    localparam [15:0] SM = 16'd124, FM = 16'd32;     // PRESCALE at 50 MHz
    localparam [23:0] T20MS = 24'd1000000, T1MS = 24'd50000;
    parameter TR = 300;                              // bus rise time (ns)

    reg pclk = 1'b0;
    always #10 pclk = ~pclk;
    reg presetn = 1'b0;

    wire        psel0, penable0, pwrite0, psel1, penable1, pwrite1;
    wire [7:0]  paddr0, paddr1;
    wire [31:0] pwdata0, pwdata1, prdata0, prdata1;
    wire        irq0, irq1;
    /* verilator lint_off UNUSEDSIGNAL */
    wire        pready0, pslverr0, pready1, pslverr1, scl_o0, sda_o0, scl_o1, sda_o1;
    /* verilator lint_on UNUSEDSIGNAL */

    // open-drain bus: TR rise (pull-up RC), 10 ns fall
    wire m0_scl_oe, m0_sda_oe, m1_scl_oe, m1_sda_oe, s_scl_oe, s_sda_oe;
    reg  tb_scl_low = 1'b0, tb_sda_low = 1'b0;      // faults on the wire
    reg  g_scl = 1'b0, g_sda = 1'b0;                // spikes at dut0's pins only
    wire #(TR, 10) scl = ~(m0_scl_oe | m1_scl_oe | s_scl_oe | tb_scl_low);
    wire #(TR, 10) sda = ~(m0_sda_oe | m1_sda_oe | s_sda_oe | tb_sda_low);

    model_apb_cpu m0 (.pclk(pclk), .psel(psel0), .penable(penable0), .pwrite(pwrite0),
                .paddr(paddr0), .pwdata(pwdata0), .prdata(prdata0));
    model_apb_cpu m1 (.pclk(pclk), .psel(psel1), .penable(penable1), .pwrite(pwrite1),
                .paddr(paddr1), .pwdata(pwdata1), .prdata(prdata1));

    i2c_master_top dut0 (
        .pclk(pclk), .presetn(presetn),
        .psel(psel0), .penable(penable0), .pwrite(pwrite0), .paddr(paddr0), .pwdata(pwdata0),
        .prdata(prdata0), .pready(pready0), .pslverr(pslverr0), .irq(irq0),
        .scl_i(scl ^ g_scl), .sda_i(sda ^ g_sda), .scl_o(scl_o0), .sda_o(sda_o0),
        .scl_oe(m0_scl_oe), .sda_oe(m0_sda_oe)
    );
    i2c_master_top dut1 (
        .pclk(pclk), .presetn(presetn),
        .psel(psel1), .penable(penable1), .pwrite(pwrite1), .paddr(paddr1), .pwdata(pwdata1),
        .prdata(prdata1), .pready(pready1), .pslverr(pslverr1), .irq(irq1),
        .scl_i(scl), .sda_i(sda), .scl_o(scl_o1), .sda_o(sda_o1),
        .scl_oe(m1_scl_oe), .sda_oe(m1_sda_oe)
    );
    model_i2c_target #(.SADDR(SADDR)) tgt (.scl(scl), .sda(sda), .scl_oe(s_scl_oe), .sda_oe(s_sda_oe));
    chk_i2c_timing chk (.scl(scl), .sda(sda));

    // ---- bookkeeping ---------------------------------------------------------
    integer    errors = 0, ntests = 0, fails_before, nscl = 0, n0, i;
    reg [7:0]  f, f0, f1;
    reg [31:0] st, st0, st1, r;
    reg [15:0] v;
    reg        m1_drove = 1'b0;
    realtime   t0, t_m0_stop, t_m1, tp0, tp_last = 0, tp_min = 1e9;
    integer    ncyc;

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

    task begin_test(input [8*96-1:0] name);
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

    task ok_done(input [7:0] fl, input [8*48-1:0] what);
        check(fl == 8'h01, what);
    endtask

    // write pointer + n data bytes (n = 1 or 2), ACK expected everywhere
    task write_regs(input [7:0] ptr, input [7:0] d0, input [7:0] d1, input two);
        begin
            m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address: DONE, ACK");
            m0.run(WR, ptr, f, st);                  ok_done(f, "pointer: DONE, ACK");
            if (two) begin
                m0.run(WR, d0, f, st);               ok_done(f, "data: DONE, ACK");
                m0.run(WR | STO, d1, f, st);         ok_done(f, "last data + STOP: DONE");
            end else begin
                m0.run(WR | STO, d0, f, st);         ok_done(f, "data + STOP: DONE");
            end
            check(released0, "bus released after STOP");
        end
    endtask

    // pointer write, repeated START, read two bytes (low byte first)
    task read_sr(input [7:0] ptr, output [15:0] val);
        begin
            m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address: DONE, ACK");
            m0.run(WR, ptr, f, st);                  ok_done(f, "pointer: DONE, ACK");
            m0.run(STA | WR, {SADDR, 1'b1}, f, st); ok_done(f, "address after Sr: DONE, ACK");
            m0.run(RD, 8'd0, f, st);                 ok_done(f, "read byte: DONE");
            m0.rd(RXD, r); val[7:0] = r[7:0];
            m0.run(RD | NACK | STO, 8'd0, f, st);    ok_done(f, "last byte + STOP: DONE");
            m0.rd(RXD, r); val[15:8] = r[7:0];
            check(released0, "bus released after STOP");
        end
    endtask

    // ---- tests ---------------------------------------------------------------
    initial begin
        $display("tb_i2c_master_top: self-recovering I2C master, TC-01..TC-22");
        reset_all;

        begin_test("TC-01 reset values, VERSION, bus released");
        #2000;
        m0.rd(CTRL, r);  check(r == 32'h0, "CTRL");
        m0.rd(PRESC, r); check(r == 32'h7C, "PRESCALE");
        m0.rd(TOUT, r);  check(r == 32'h000F_4240, "TIMEOUT");
        m0.rd(TXD, r);   check(r == 32'h0, "TXDATA");
        m0.rd(RXD, r);   check(r == 32'h0, "RXDATA");
        m0.rd(CMD, r);   check(r == 32'h0, "CMD reads 0");
        m0.rd(STAT, r);  check(r == 32'h18, "STATUS: idle, both lines high");
        m0.rd(FLAGS, r); check(r == 32'h0, "FLAGS");
        m0.rd(INTEN, r); check(r == 32'h0, "INT_EN");
        m0.rd(VER, r);   check(r == 32'h0000_0002, "VERSION");
        m0.rd(8'h3C, r); check(r == 32'h0, "unmapped address reads 0");
        check(!irq0 && released0 && !m1_scl_oe && !m1_sda_oe, "no irq, both masters release");
        end_test;

        m0.setup(SM, T20MS, 1'b1, 1'b0);
        chk.fm = 1'b0; chk.enable = 1'b1;
        #20000;

        begin_test("TC-02 write one byte and several bytes");
        write_regs(8'h20, 8'hA5, 8'h00, 1'b0);
        check(tgt.mem[8'h20] == 8'hA5, "one byte written");
        write_regs(8'h30, 8'h11, 8'h22, 1'b1);
        check(tgt.mem[8'h30] == 8'h11 && tgt.mem[8'h31] == 8'h22, "two bytes written");
        m0.rd(STAT, r);  check(!r[S_BBUSY], "BUS_BUSY = 0 after STOP");
        end_test;

        begin_test("TC-03 read one byte and several bytes, NACK on the last");
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address");
        m0.run(WR | STO, 8'h30, f, st);          ok_done(f, "pointer + STOP");
        m0.run(STA | WR, {SADDR, 1'b1}, f, st); ok_done(f, "address, read");
        m0.run(RD | NACK | STO, 8'd0, f, st);    ok_done(f, "one byte + STOP");
        m0.rd(RXD, r); check(r[7:0] == 8'h11, "one byte read");
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address");
        m0.run(WR | STO, 8'h30, f, st);          ok_done(f, "pointer + STOP");
        m0.run(STA | WR, {SADDR, 1'b1}, f, st); ok_done(f, "address, read");
        m0.run(RD, 8'd0, f, st);                 m0.rd(RXD, r); check(r[7:0] == 8'h11, "byte 1");
        m0.run(RD | NACK | STO, 8'd0, f, st);    m0.rd(RXD, r); check(r[7:0] == 8'h22, "byte 2");
        check(released0, "bus released");
        end_test;

        begin_test("TC-04 repeated START: BQ76952 cell 1 voltage");
        tgt.mem[8'h14] = 8'h34; tgt.mem[8'h15] = 8'h0E;
        read_sr(8'h14, v);
        check(v == 16'h0E34, "read value");
        $display("  cell 1 = %0d mV", v);
        end_test;

        begin_test("TC-05 address NACK and data NACK: the core sends the STOP itself");
        tgt.absent = 1'b1;
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        check(f == 8'h03 && st[S_RXNACK], "address: DONE + NACK, RX_NACK = 1");
        check(released0 && !st[S_BBUSY], "bus released by a STOP, BUS_BUSY = 0");
        m0.run(STO, 8'd0, f, st);                check(f == 8'h80, "STO rejected: bus already let go");
        tgt.absent = 1'b0;
        tgt.nack_at = 2;
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address ACK");
        m0.run(WR, 8'h20, f, st);                ok_done(f, "pointer ACK");
        m0.run(WR, 8'h77, f, st);
        check(f == 8'h03 && st[S_RXNACK], "data: DONE + NACK, RX_NACK = 1");
        check(released0 && !st[S_BBUSY], "bus released by a STOP, BUS_BUSY = 0");
        tgt.nack_at = 0;
        write_regs(8'h28, 8'h66, 8'h00, 1'b0);
        check(tgt.mem[8'h28] == 8'h66, "next transfer works");
        end_test;

        begin_test("TC-06 SCL frequency from PRESCALE: 124 and 32");
        tp_min = 1e9;
        write_regs(8'h40, 8'h01, 8'h02, 1'b1);
        $display("  PRESCALE 124: fastest SCL period %0.0f ns = %0.1f kHz", tp_min, 1e6 / tp_min);
        check(1e6 / tp_min > 90.0 && 1e6 / tp_min <= 100.0, "Standard-mode 90..100 kHz");
        m0.setup(FM, T20MS, 1'b1, 1'b0); chk.fm = 1'b1; #20000;
        tp_min = 1e9;
        write_regs(8'h40, 8'h11, 8'h22, 1'b1);
        read_sr(8'h40, v);
        check(v == 16'h2211, "Fast-mode data");
        $display("  PRESCALE 32: fastest SCL period %0.0f ns = %0.1f kHz", tp_min, 1e6 / tp_min);
        check(1e6 / tp_min > 300.0 && 1e6 / tp_min <= 400.0, "Fast-mode 300..400 kHz");
        m0.setup(SM, T20MS, 1'b1, 1'b0); chk.fm = 1'b0; #20000;
        end_test;

        begin_test("TC-07 clock stretching 50 us after each ACK and before each read byte");
        tgt.stretch_ns = 50000;
        tgt.mem[8'h14] = 8'h77; tgt.mem[8'h15] = 8'h0D;
        read_sr(8'h14, v);
        check(v == 16'h0D77, "read value");
        tgt.stretch_ns = 0;
        end_test;

        begin_test("TC-08 stretch 3 ms > TIMEOUT 1 ms");
        m0.setup(SM, T1MS, 1'b1, 1'b0); #20000;
        tgt.stretch_ns = 3000000;
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address ACK");
        t0 = $realtime;
        m0.run(WR, 8'h20, f, st);
        check(f == 8'h08 && !st[S_BUSY] && released0, "TIMEOUT, BUSY = 0, bus released");
        $display("  command ended after %0.0f us", ($realtime - t0) / 1000.0);
        check($realtime - t0 < 1100000, "ended within TIMEOUT + 100 us");
        #3000000;
        tgt.stretch_ns = 0;
        #100000;
        write_regs(8'h22, 8'h5A, 8'h00, 1'b0);
        check(tgt.mem[8'h22] == 8'h5A, "next command works once the target lets go");
        end_test;

        begin_test("TC-09 40 ns spikes on SCL and SDA pins, FLT_EN = 1");
        fork
            write_regs(8'h24, 8'hC3, 8'h3C, 1'b1);
            for (i = 0; i < 60; i = i + 1) begin
                #(3700 + 97 * i) g_scl = 1'b1; #40 g_scl = 1'b0;
                #1900 g_sda = 1'b1; #40 g_sda = 1'b0;
            end
        join
        check(tgt.mem[8'h24] == 8'hC3 && tgt.mem[8'h25] == 8'h3C, "target memory");
        end_test;

        begin_test("TC-10 target holds SDA after a reset mid-read: BUS_STUCK, RECOVER");
        tgt.mem[8'h30] = 8'h00;
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        m0.run(WR, 8'h30, f, st);
        m0.run(STA | WR, {SADDR, 1'b1}, f, st);
        m0.wr(CMD, {26'd0, RD});
        #35000;
        chk.enable = 1'b0;
        reset_all;
        #2000;
        check(sda === 1'b0 && scl === 1'b1, "target holds SDA low after the reset");
        m0.setup(SM, T1MS, 1'b1, 1'b0);
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        check(f == 8'h10 && released0, "BUS_STUCK, nothing sent");
        chk.enable = 1'b1;
        n0 = nscl;
        m0.run(REC, 8'd0, f, st);
        check(f == 8'h20 && released0, "REC_DONE");
        check(scl === 1'b1 && sda === 1'b1, "bus idle");
        $display("  recovery used %0d SCL pulses, the last one a good STOP", nscl - n0);
        tgt.mem[8'h14] = 8'h34; tgt.mem[8'h15] = 8'h0E;
        read_sr(8'h14, v);
        check(v == 16'h0E34, "next read works");
        end_test;

        begin_test("TC-11 SDA held low for ever: 9 STOP attempts, REC_FAIL");
        tb_sda_low = 1'b1;              // SDA falls while SCL is high: the checker sees a
        #10000;                         // START, so wait past its tHD;STA before pulsing
        n0 = nscl;
        m0.run(REC, 8'd0, f, st);
        check(f == 8'h40 && released0, "REC_FAIL, bus released");
        check(nscl - n0 == 9, "9 pulses, each a STOP attempt");
        tb_sda_low = 1'b0;
        #100000;
        end_test;

        begin_test("TC-12 SCL held low for ever: TIMEOUT, recovery cannot help");
        chk.enable = 1'b0;
        tb_scl_low = 1'b1;
        #2000;
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        check(f == 8'h08 && released0, "START: TIMEOUT");
        m0.run(REC, 8'd0, f, st);
        check(f == 8'h08 && released0, "RECOVER: TIMEOUT");
        tb_scl_low = 1'b0;
        #100000;
        chk.enable = 1'b1;
        end_test;

        begin_test("TC-13 AUTO_REC = 1: recovery runs by itself after BUS_STUCK");
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        m0.run(WR, 8'h30, f, st);
        m0.run(STA | WR, {SADDR, 1'b1}, f, st);
        m0.wr(CMD, {26'd0, RD});
        #35000;
        chk.enable = 1'b0;
        reset_all;
        #2000;
        m0.setup(SM, T1MS, 1'b1, 1'b1);
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        check(f == 8'h30 && released0, "BUS_STUCK + REC_DONE in one command");
        chk.enable = 1'b1;
        read_sr(8'h14, v);
        check(v == 16'h0E34, "retry works");
        m0.setup(SM, T20MS, 1'b1, 1'b0); #20000;
        end_test;

        begin_test("TC-14 arbitration: two masters start together, different speeds");
        m1.setup(16'd134, T20MS, 1'b1, 1'b0);
        #100000;
        m1_drove = 1'b0;
        fork
            m0.run(STA | WR, {SADDR, 1'b0}, f0, st0);
            m1.run(STA | WR, {7'h0A, 1'b0}, f1, st1);
        join
        check(m1_drove, "dut1 really drove SDA (simultaneous start)");
        check(f1 == 8'h04, "dut1: ARB_LOST");
        check(f0 == 8'h01, "dut0: won, DONE with ACK");
        m0.run(WR, 8'h50, f, st);
        m0.run(WR | STO, 8'h77, f, st);
        check(tgt.mem[8'h50] == 8'h77, "winner's data written");
        m1.run(STA | WR, {7'h0A, 1'b0}, f1, st1);
        check(f1 == 8'h03, "dut1 retry: no target at 0x0A, DONE + NACK");
        check(!m1_scl_oe && !m1_sda_oe, "dut1 let the bus go after the NACK");
        end_test;

        begin_test("TC-15 rejected commands: busy, illegal bits, EN = 0, no bus; TIMEOUT = 0 ignored");
        m0.wr(TOUT, 32'd0);
        m0.rd(TOUT, r);                    check(r == {8'd0, T20MS}, "TIMEOUT = 0 ignored, old value kept");
        n0 = nscl;
        m0.run(WR, 8'h00, f, st);          check(f == 8'h80, "WR without the bus");
        m0.run(STO, 8'd0, f, st);          check(f == 8'h80, "STO without the bus");
        m0.run(STA, 8'd0, f, st);          check(f == 8'h80, "STA alone");
        m0.run(STA | RD, 8'd0, f, st);     check(f == 8'h80, "STA + RD");
        m0.run(WR | RD, 8'd0, f, st);      check(f == 8'h80, "WR + RD");
        m0.run(REC | STA, 8'd0, f, st);    check(f == 8'h80, "RECOVER + STA");
        m0.wr(CTRL, 32'h2);                // FLT_EN only, EN = 0
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); check(f == 8'h80, "EN = 0");
        m0.wr(CTRL, 32'h3);
        #2000;
        check(nscl == n0, "no SCL edge for rejected commands");
        m0.wr(FLAGS, 32'hFF);
        m0.wr(TXD, {24'd0, SADDR, 1'b0});
        m0.wr(CMD, {26'd0, STA | WR});
        m0.wr(CMD, {26'd0, STO});          // rejected: busy
        m0.rd(STAT, st);
        while (st[S_BUSY]) begin #1000; m0.rd(STAT, st); end
        m0.rd(FLAGS, r);                   check(r[7:0] == 8'h81, "first command DONE, second CMD_REJ");
        m0.run(RD | STO, 8'd0, f, st);     check(f == 8'h80, "RD + STO without NACK");
        m0.run(STO, 8'd0, f, st);          ok_done(f, "STO");
        check(released0, "bus released");
        end_test;

        begin_test("TC-16 soft reset in the middle of a byte");
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        m0.wr(TXD, 32'h20);
        m0.wr(CMD, {26'd0, WR});
        #25000;
        chk.enable = 1'b0;
        m0.wr(CTRL, 32'h7);                // EN | FLT_EN | SOFT_RST
        #200;
        check(released0, "lines released at once");
        m0.rd(STAT, st);  check(!st[S_BUSY], "BUSY = 0");
        m0.rd(FLAGS, r);  check(r == 32'h0, "FLAGS cleared");
        m0.rd(CTRL, r);   check(r == 32'h3, "configuration kept, SOFT_RST reads 0");
        m0.rd(PRESC, r);  check(r == {16'd0, SM}, "PRESCALE kept");
        #100000;
        chk.enable = 1'b1;
        write_regs(8'h26, 8'h5A, 8'h00, 1'b0);
        check(tgt.mem[8'h26] == 8'h5A, "next transfer works");
        end_test;

        begin_test("TC-17 interrupt follows INT_EN and falls on W1C");
        m0.wr(INTEN, 32'h01);
        m0.run(STA | WR, {SADDR, 1'b0}, f, st);
        @(posedge pclk); check(irq0, "irq on DONE");
        m0.wr(FLAGS, 32'h01);
        @(posedge pclk); check(!irq0, "irq falls after W1C");
        m0.wr(INTEN, 32'h00);
        m0.run(STO, 8'd0, f, st);
        @(posedge pclk); check(!irq0 && f == 8'h01, "masked: flag set, no irq");
        m0.wr(INTEN, 32'h80);
        m0.run(WR, 8'h00, f, st);
        @(posedge pclk); check(irq0 && f == 8'h80, "irq on CMD_REJ");
        m0.wr(FLAGS, 32'h80);
        @(posedge pclk); check(!irq0, "irq falls");
        m0.wr(INTEN, 32'h00);
        end_test;

        begin_test("TC-19 bus busy: dut1 waits for the STOP of a slower dut0");
        // dut0 at about 31 kHz: its SCL high phases (16 us, SDA high) last longer than
        // dut1's bus-free time (4 ticks = 10.8 us), so only the START/STOP busy flag
        // keeps dut1 from starting in the middle of dut0's transfer
        m0.setup(16'd399, T20MS, 1'b1, 1'b0);
        tgt.stretch_ns = 100000;
        fork
            begin
                write_regs(8'h60, 8'hC3, 8'h3C, 1'b1);
                t_m0_stop = $realtime;
            end
            begin
                #30000;
                m1.run(STA | WR, {SADDR, 1'b0}, f1, st1);
                t_m1 = $realtime;
                check(f1 == 8'h01, "dut1: DONE with ACK, no collision");
                m1.run(WR, 8'h62, f1, st1);
                m1.run(WR | STO, 8'h99, f1, st1);
            end
        join
        check(t_m1 > t_m0_stop, "dut1 started after dut0's STOP");
        check(tgt.mem[8'h60] == 8'hC3 && tgt.mem[8'h61] == 8'h3C && tgt.mem[8'h62] == 8'h99,
              "both transfers in target memory");
        tgt.stretch_ns = 0;
        m1.wr(CTRL, 32'd0);
        m0.setup(SM, T20MS, 1'b1, 1'b0);
        end_test;

        begin_test("TC-20 CPU goes quiet mid-transfer: STOP after TIMEOUT, TIMEOUT flag");
        m0.setup(SM, T1MS, 1'b1, 1'b0); #20000;
        m0.wr(INTEN, 32'h08);
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address ACK, core holds the bus");
        m0.wr(FLAGS, 32'h01);              // clear DONE, then the CPU stops issuing commands
        t0 = $realtime;
        #500000;
        check(m0_scl_oe && !irq0, "still holding SCL low at TIMEOUT / 2");
        fork : wait_irq
            @(posedge irq0) disable wait_irq;
            #2000000 disable wait_irq;
        join
        $display("  irq after %0.0f us", ($realtime - t0) / 1000.0);
        check(irq0, "irq on TIMEOUT");
        check($realtime - t0 > 1000000 && $realtime - t0 < 1100000,
              "STOP within TIMEOUT .. TIMEOUT + 100 us");
        m0.rd(FLAGS, r);  check(r == 32'h08, "FLAGS = TIMEOUT only");
        if (r != 32'h08) $display("  FLAGS = %h", r);
        m0.rd(STAT, st);  check(!st[S_BUSY] && !st[S_BBUSY], "BUSY = 0, BUS_BUSY = 0 (STOP seen)");
        check(released0 && scl === 1'b1 && sda === 1'b1, "bus released, both lines high");
        m0.wr(INTEN, 32'h00);
        m0.run(WR, 8'h20, f, st);          check(f == 8'h80, "WR rejected: the core no longer holds the bus");
        write_regs(8'h2A, 8'h3C, 8'h00, 1'b0);
        check(tgt.mem[8'h2A] == 8'h3C, "next transfer works");
        m0.setup(SM, T20MS, 1'b1, 1'b0);
        end_test;

        begin_test("TC-21 one-command ping, RD + NACK without STOP, PRESCALE below 4, W1C racing an event");
        // address-only write in a single command: the usual presence check
        m0.run(STA | WR | STO, {SADDR, 1'b0}, f, st);
        ok_done(f, "STA+WR+STO to the target: DONE with ACK");
        check(released0 && !st[S_BBUSY], "bus released, BUS_BUSY = 0");
        // last byte NACKed but the bus kept; the STOP comes as its own command
        tgt.mem[8'h44] = 8'h9C;
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address");
        m0.run(WR, 8'h44, f, st);                ok_done(f, "pointer");
        m0.run(STA | WR, {SADDR, 1'b1}, f, st); ok_done(f, "address after Sr");
        m0.run(RD | NACK, 8'd0, f, st);          ok_done(f, "RD + NACK: DONE");
        check(m0_scl_oe, "bus kept: SCL held low");
        m0.rd(RXD, r);                           check(r[7:0] == 8'h9C, "byte read");
        m0.run(STO, 8'd0, f, st);                ok_done(f, "STO");
        check(released0, "bus released");
        // PRESCALE below 4 acts as 4 (tick = 5 pclk cycles). Those clocks are above
        // Fast-mode, so the protocol checker is off; the bus keeps its 300 ns rise
        chk.enable = 1'b0;
        m0.wr(PRESC, 32'd0);
        m0.rd(PRESC, r);                         check(r == 32'd0, "PRESCALE reads back 0");
        tp_min = 1e9;
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "PRESCALE 0: address DONE with ACK");
        tp0 = tp_min;
        m0.wr(PRESC, 32'd4);
        tp_min = 1e9;
        m0.run(WR, 8'h44, f, st);                ok_done(f, "PRESCALE 4: byte DONE with ACK");
        $display("  fastest SCL period: PRESCALE 0 %0.0f ns, PRESCALE 4 %0.0f ns", tp0, tp_min);
        check(tp0 == tp_min, "PRESCALE 0 gives the PRESCALE 4 clock");
        // the STOP counts as sent if SDA is seen high within tBUF = DIV. PRESCALE 12
        // (about 1 MHz) gives 520 ns, enough for the 300 ns rise plus 5 cycles of
        // synchronizer and filter; a single sample one tick (260 ns) after the release
        // would still see SDA low and report ARB_LOST
        m0.wr(PRESC, 32'd12);
        m0.run(STO, 8'd0, f, st);                ok_done(f, "PRESCALE 12: STOP seen, DONE");
        if (f != 8'h01) $display("  FLAGS = %h", f);
        check(released0, "bus released");
        m0.wr(PRESC, {16'd0, SM});
        #20000;
        chk.enable = 1'b1;
        // a W1C write in the very cycle a new event arrives: the event wins. The first
        // run counts the cycles from the CMD write to the DONE flag, the identical
        // second run puts the access phase of the W1C write on that cycle
        m0.wr(INTEN, 32'h01);
        m0.wr(FLAGS, 32'hFF);
        m0.wr(TXD, {24'd0, SADDR, 1'b0});
        m0.wr(CMD, {26'd0, STA | WR | STO});
        ncyc = 0;
        fork : count_cyc
            forever begin @(posedge pclk); ncyc = ncyc + 1; end
            begin @(posedge irq0); disable count_cyc; end
        join
        m0.wr(FLAGS, 32'hFF);
        #20000;
        m0.wr(TXD, {24'd0, SADDR, 1'b0});
        m0.wr(CMD, {26'd0, STA | WR | STO});
        repeat (ncyc - 3) @(posedge pclk);
        m0.wr(FLAGS, 32'h01);
        m0.rd(FLAGS, r);  check(r[7:0] == 8'h01, "DONE kept: the new event wins over W1C");
        check(irq0, "irq stays high");
        m0.wr(FLAGS, 32'hFF);
        m0.wr(INTEN, 32'h00);
        #20000;
        end_test;

        begin_test("TC-22 arbitration lost at a repeated START and at a STOP");
        // same speed, same address, started together: both masters win the address.
        // Then dut0 sends a 0 bit while dut1 tries a repeated START and finds SDA low
        m1.setup(SM, T20MS, 1'b1, 1'b0);
        #100000;
        fork
            m0.run(STA | WR, {SADDR, 1'b0}, f0, st0);
            m1.run(STA | WR, {SADDR, 1'b0}, f1, st1);
        join
        check(f0 == 8'h01 && f1 == 8'h01, "same address in lockstep: both DONE with ACK");
        fork
            m0.run(WR | STO, 8'h46, f0, st0);
            m1.run(STA | WR, {SADDR, 1'b1}, f1, st1);
        join
        check(f1 == 8'h04, "dut1: ARB_LOST at its repeated START");
        check(f0 == 8'h01, "dut0: DONE, byte and STOP sent");
        check(!m1_scl_oe && !m1_sda_oe, "dut1 released the bus");
        m1.wr(CTRL, 32'd0);
        // another device pulls SDA low while dut0 sends its STOP: SDA never rises
        m0.run(STA | WR, {SADDR, 1'b0}, f, st); ok_done(f, "address, bus kept");
        tb_sda_low = 1'b1;                  // SCL is low: no START on the bus
        m0.run(STO, 8'd0, f, st);
        check(f == 8'h04 && released0, "STOP: SDA stayed low, ARB_LOST, bus released");
        tb_sda_low = 1'b0;                  // SDA rises while SCL is high: the late STOP
        #20000;
        m0.rd(STAT, st);  check(!st[S_BBUSY], "BUS_BUSY = 0 after the late STOP");
        end_test;

        begin_test("TC-18 end-of-command contract over every command above");
        check(m0.broken + m1.broken == 0, "every command ended with exactly one result");
        $display("  %0d commands checked", m0.ncmd + m1.ncmd);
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
