// Unit testbench for rtl/i2c_apb_regs.v with the parameters of the core (PRESCALE_W = 16,
// TIMEOUT_W = 24, MIN_PRESCALE = 4). The testbench is the APB master and also drives the
// status inputs and the one-cycle events that the byte controller would send.
//   REG-01 reset values           REG-02 RW registers and their widths
//   REG-03 read-only and unmapped REG-04 TIMEOUT = 0 is ignored
//   REG-05 PRESCALE below MIN_PRESCALE acts as MIN_PRESCALE
//   REG-06 which CMD writes start a command and which set CMD_REJ
//   REG-07 sticky FLAGS, W1C, an event wins over a clear in the same cycle
//   REG-08 irq = |(FLAGS & INT_EN)   REG-09 SOFT_RST         REG-10 EN = 0 holds srst
`timescale 1ns/1ps
module tb_i2c_apb_regs;
    localparam PW = 16, TW = 24, MINP = 4;
    localparam [7:0] CTRL = 8'h00, PRESC = 8'h04, TOUT = 8'h08, TXD = 8'h0C, RXD = 8'h10,
                     CMD = 8'h14, STAT = 8'h18, FLAGS = 8'h1C, INTEN = 8'h20, VER = 8'h24;
    localparam [7:0] F_DONE = 8'h01, F_NACK = 8'h02, F_ARB = 8'h04, F_TOUT = 8'h08,
                     F_REJ = 8'h80;

    reg clk = 1'b0;
    always #10 clk = ~clk;
    reg         rst_n = 1'b0;
    reg         psel = 1'b0, penable = 1'b0, pwrite = 1'b0;
    reg  [7:0]  paddr = 8'd0;
    reg  [31:0] pwdata = 32'd0;
    wire [31:0] prdata;
    wire        pready, pslverr, irq, flt_en, auto_rec, srst, go;
    wire [PW+1:0] div;
    wire [TW-1:0] tout;
    wire [7:0]  txd;
    reg  [7:0]  rxd = 8'd0;
    reg         busy = 1'b0, own = 1'b0, bus_busy = 1'b0, rx_nack = 1'b0, scl = 1'b1, sda = 1'b1;
    reg  [6:0]  ev = 7'd0;

    i2c_apb_regs #(.PW(PW), .TW(TW), .MIN_PRESCALE(MINP)) dut (
        .clk(clk), .rst_n(rst_n),
        .psel(psel), .penable(penable), .pwrite(pwrite), .paddr(paddr), .pwdata(pwdata),
        .prdata(prdata), .pready(pready), .pslverr(pslverr), .irq(irq),
        .flt_en(flt_en), .auto_rec(auto_rec), .srst(srst), .div(div), .tout(tout),
        .txd(txd), .go(go), .rxd(rxd), .busy(busy), .own(own), .bus_busy(bus_busy),
        .rx_nack(rx_nack), .scl(scl), .sda(sda), .ev(ev)
    );

    // go pulses and srst cycles, counted by the tests
    integer n_go = 0, n_srst = 0;
    always @(posedge clk) begin
        if (go)   n_go   = n_go + 1;
        if (srst) n_srst = n_srst + 1;
    end

    integer     errors = 0, ntests = 0, fails_before, k;
    reg  [31:0] r;

    task check(input cond, input [8*72-1:0] msg);
        if (!cond) begin
            errors = errors + 1;
            $display("  [FAIL] %0t ns: %0s", $realtime, msg);
        end
    endtask

    task check_rd(input [7:0] a, input [31:0] want, input [8*48-1:0] msg);
        begin
            rd(a, r);
            if (r !== want) begin
                errors = errors + 1;
                $display("  [FAIL] %0t ns: %0s: read %h, expected %h", $realtime, msg, r, want);
            end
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

    // APB3 transfers: setup phase, then access phase; the write lands on the third edge
    task wr(input [7:0] a, input [31:0] d);
        begin
            @(posedge clk);
            psel <= 1'b1; penable <= 1'b0; pwrite <= 1'b1; paddr <= a; pwdata <= d;
            @(posedge clk);
            penable <= 1'b1;
            @(posedge clk);
            psel <= 1'b0; penable <= 1'b0; pwrite <= 1'b0;
        end
    endtask

    task rd(input [7:0] a, output [31:0] d);
        begin
            @(posedge clk);
            psel <= 1'b1; penable <= 1'b0; pwrite <= 1'b0; paddr <= a;
            @(posedge clk);
            penable <= 1'b1;
            @(posedge clk);
            d = prdata;
            psel <= 1'b0; penable <= 1'b0;
        end
    endtask

    // one CMD write; ok = 1 if it should start a command
    task try_cmd(input [5:0] c, input ok, input [8*48-1:0] msg);
        begin
            wr(FLAGS, 32'hFF);
            k = n_go;
            wr(CMD, {26'd0, c});
            @(posedge clk); #1;
            rd(FLAGS, r);
            if (ok) check(n_go == k + 1 && !r[7], msg);
            else    check(n_go == k && r[7], msg);
        end
    endtask

    // one-cycle event from the byte controller
    task event_pulse(input [6:0] e);
        begin
            @(posedge clk); ev <= e;
            @(posedge clk); ev <= 7'd0;
        end
    endtask

    initial begin
        $display("tb_i2c_apb_regs: APB register block, REG-01..REG-10");
        #55 rst_n = 1'b1;
        repeat (3) @(posedge clk);
        #1;

        begin_test("REG-01 reset values; PREADY = 1, PSLVERR = 0; EN = 0 holds srst");
        check_rd(CTRL,  32'h0000_0000, "CTRL");
        check_rd(PRESC, 32'h0000_007C, "PRESCALE");
        check_rd(TOUT,  32'd1_000_000, "TIMEOUT");
        check_rd(TXD,   32'h0000_0000, "TXDATA");
        check_rd(FLAGS, 32'h0000_0000, "FLAGS");
        check_rd(INTEN, 32'h0000_0000, "INT_EN");
        check_rd(VER,   32'h0000_0002, "VERSION");
        check(pready === 1'b1 && pslverr === 1'b0, "PREADY = 1, PSLVERR = 0");
        check(div == 2 * (8'h7C + 1), "DIV = 2 x (PRESCALE + 1) = 250");
        check(tout == 1_000_000 && !irq && !flt_en && !auto_rec, "outputs at reset");
        check(srst, "srst = 1 while EN = 0");
        end_test;

        begin_test("REG-02 RW registers read back what was written, cut to their widths");
        wr(CTRL, 32'hFFFF_FFFB);                     // every bit but SOFT_RST
        check_rd(CTRL, 32'h0000_000B, "CTRL keeps EN, FLT_EN, AUTO_REC");
        check(flt_en && auto_rec && !srst, "FLT_EN, AUTO_REC out; EN = 1 lifts srst");
        wr(PRESC, 32'hFFFF_1234);
        check_rd(PRESC, 32'h0000_1234, "PRESCALE is 16 bits");
        wr(TOUT, 32'hAB12_3456);
        check_rd(TOUT, 32'h0012_3456, "TIMEOUT is 24 bits");
        check(tout == 24'h12_3456, "tout output follows");
        wr(TXD, 32'h0000_01A7);
        check_rd(TXD, 32'h0000_00A7, "TXDATA is 8 bits");
        check(txd == 8'hA7, "txd output follows");
        wr(INTEN, 32'hFFFF_FF5A);
        check_rd(INTEN, 32'h0000_005A, "INT_EN is 8 bits");
        wr(INTEN, 32'h0);
        end_test;

        begin_test("REG-03 read-only registers follow their inputs; unmapped addresses read 0");
        rxd = 8'hC3;
        check_rd(RXD, 32'h0000_00C3, "RXDATA = rxd");
        wr(RXD, 32'h0000_0011);
        check_rd(RXD, 32'h0000_00C3, "RXDATA ignores writes");
        {sda, scl, rx_nack, bus_busy, busy} = 5'b10110;
        check_rd(STAT, 32'h0000_0016, "STATUS = {SDA, SCL, RX_NACK, BUS_BUSY, BUSY}");
        {sda, scl, rx_nack, bus_busy, busy} = 5'b11000;
        check_rd(STAT, 32'h0000_0018, "STATUS follows its inputs");
        wr(VER, 32'hFFFF_FFFF);
        check_rd(VER, 32'h0000_0002, "VERSION ignores writes");
        check_rd(CMD, 32'h0000_0000, "CMD reads 0");
        wr(8'h28, 32'hFFFF_FFFF);
        wr(8'h3C, 32'hFFFF_FFFF);
        check_rd(8'h28, 32'h0000_0000, "unmapped 0x28 reads 0");
        check_rd(8'h3C, 32'h0000_0000, "unmapped 0x3C reads 0");
        check_rd(TXD, 32'h0000_00A7, "writes to unmapped addresses change nothing");
        end_test;

        begin_test("REG-04 writing 0 to TIMEOUT is ignored");
        wr(TOUT, 32'd50_000);
        wr(TOUT, 32'd0);
        check_rd(TOUT, 32'd50_000, "TIMEOUT keeps its old value");
        check(tout == 24'd50_000, "tout never 0");
        end_test;

        begin_test("REG-05 PRESCALE below MIN_PRESCALE = 4 acts as 4 (DIV = 10), reads back as written");
        wr(PRESC, 32'd0);  #1 check(div == 10, "PRESCALE 0: DIV = 10");
        wr(PRESC, 32'd2);  #1 check(div == 10, "PRESCALE 2: DIV = 10");
        check_rd(PRESC, 32'd2, "PRESCALE reads 2");
        wr(PRESC, 32'd4);  #1 check(div == 10, "PRESCALE 4: DIV = 10");
        wr(PRESC, 32'd5);  #1 check(div == 12, "PRESCALE 5: DIV = 12");
        wr(PRESC, 32'd32); #1 check(div == 66, "PRESCALE 32: DIV = 66");
        end_test;

        begin_test("REG-06 CMD: legal patterns start a command, the rest set CMD_REJ");
        wr(CTRL, 32'h1);                              // EN = 1
        own = 1'b0; busy = 1'b0;
        try_cmd(6'h05, 1'b1, "STA+WR, bus not held: go");
        try_cmd(6'h07, 1'b1, "STA+WR+STO, bus not held: go");
        try_cmd(6'h20, 1'b1, "RECOVER, bus not held: go");
        try_cmd(6'h04, 1'b0, "WR without the bus: rejected");
        try_cmd(6'h08, 1'b0, "RD without the bus: rejected");
        try_cmd(6'h02, 1'b0, "STO without the bus: rejected");
        own = 1'b1;
        try_cmd(6'h04, 1'b1, "WR, bus held: go");
        try_cmd(6'h06, 1'b1, "WR+STO, bus held: go");
        try_cmd(6'h08, 1'b1, "RD, bus held: go");
        try_cmd(6'h18, 1'b1, "RD+NACK, bus held: go");
        try_cmd(6'h1A, 1'b1, "RD+NACK+STO, bus held: go");
        try_cmd(6'h02, 1'b1, "STO, bus held: go");
        try_cmd(6'h05, 1'b1, "STA+WR, bus held (repeated START): go");
        try_cmd(6'h00, 1'b0, "no bit set: rejected");
        try_cmd(6'h01, 1'b0, "STA alone: rejected");
        try_cmd(6'h0C, 1'b0, "WR+RD: rejected");
        try_cmd(6'h0A, 1'b0, "RD+STO without NACK: rejected");
        try_cmd(6'h21, 1'b0, "RECOVER+STA: rejected");
        busy = 1'b1;
        try_cmd(6'h05, 1'b0, "legal command while BUSY: rejected");
        busy = 1'b0; own = 1'b0;
        wr(CTRL, 32'h0);                              // EN = 0
        try_cmd(6'h05, 1'b0, "legal command with EN = 0: rejected");
        wr(CTRL, 32'h1);
        end_test;

        begin_test("REG-07 FLAGS: events stick, W1C clears only the bits written 1, an event wins");
        wr(FLAGS, 32'hFF);
        event_pulse(7'b000_0101);                     // DONE and ARB_LOST
        check_rd(FLAGS, {24'd0, F_DONE | F_ARB}, "events stick");
        wr(FLAGS, 32'h00);
        check_rd(FLAGS, {24'd0, F_DONE | F_ARB}, "writing 0 clears nothing");
        wr(FLAGS, {24'd0, F_DONE});
        check_rd(FLAGS, {24'd0, F_ARB}, "W1C clears only DONE");
        fork                                          // TIMEOUT clear and TIMEOUT event on one edge
            wr(FLAGS, {24'd0, F_ARB | F_TOUT});
            begin
                @(posedge clk); @(posedge clk);
                ev <= 7'b000_1000;
                @(posedge clk);
                ev <= 7'd0;
            end
        join
        check_rd(FLAGS, {24'd0, F_TOUT}, "event in the clearing cycle wins, ARB cleared");
        wr(FLAGS, 32'hFF);
        check_rd(FLAGS, 32'h0, "all cleared");
        end_test;

        begin_test("REG-08 irq = |(FLAGS & INT_EN)");
        event_pulse(7'b000_0010);                     // NACK
        @(posedge clk); #1;
        check(!irq, "flag set, INT_EN = 0: no irq");
        wr(INTEN, {24'd0, F_DONE});
        #1 check(!irq, "other bit enabled: no irq");
        wr(INTEN, {24'd0, F_NACK});
        #1 check(irq, "NACK enabled: irq");
        wr(FLAGS, {24'd0, F_NACK});
        #1 check(!irq, "flag cleared: irq falls");
        wr(INTEN, 32'h0);
        end_test;

        begin_test("REG-09 SOFT_RST: one srst cycle, FLAGS cleared, settings kept, reads 0");
        wr(PRESC, 32'd124);
        event_pulse(7'b000_0001);
        @(posedge clk); #1;
        k = n_srst;
        wr(CTRL, 32'h0000_0005);                      // EN = 1, SOFT_RST
        repeat (3) @(posedge clk); #1;
        check(n_srst == k + 1, "srst high for exactly one cycle");
        check_rd(FLAGS, 32'h0, "FLAGS cleared");
        check_rd(CTRL, 32'h0000_0001, "SOFT_RST reads 0, EN kept");
        check_rd(PRESC, 32'd124, "PRESCALE kept");
        end_test;

        begin_test("REG-10 EN = 0 holds srst high");
        wr(CTRL, 32'h0);
        @(posedge clk); #1;
        check(srst, "srst = 1 with EN = 0");
        wr(CTRL, 32'h1);
        @(posedge clk); #1;
        check(!srst, "srst = 0 with EN = 1");
        end_test;

        $display("----------------------------------------------------------------");
        if (errors == 0) $display("ALL %0d TESTS PASS", ntests);
        else             $display("FAILED: %0d error(s)", errors);
        $finish;
    end

    initial begin
        #10_000_000;
        $display("GLOBAL TIMEOUT");
        $finish;
    end
endmodule
