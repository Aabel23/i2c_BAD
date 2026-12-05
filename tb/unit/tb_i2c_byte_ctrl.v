// Unit testbench for rtl/i2c_byte_ctrl.v. The real bit engine and bus monitor are
// replaced by the testbench: a stand-in bit engine answers each primitive after LAT
// cycles with the bit and the error a test asks for, so an error can be placed on any
// bit. bus_free, stuck and the line levels are set directly. TIMEOUT = 100 cycles.
//   BYT-01 reset                      BYT-02 STA+WR, ACK
//   BYT-03 WR, then WR+STO            BYT-04 RD with ACK, RD+NACK+STO
//   BYT-05 repeated START, STO alone  BYT-06 NACK after WR: STOP by itself
//   BYT-07 arbitration lost at bits 0, 3, 7                BYT-08 bit engine TIMEOUT
//   BYT-09 STOP that SDA never follows                     BYT-10 wait for a free bus
//   BYT-11 bus stuck before START     BYT-12 AUTO_REC      BYT-13 RECOVER: 9 attempts
//   BYT-14 CPU silent while the core holds the bus         BYT-15 srst mid-command
`timescale 1ns/1ps
module tb_i2c_byte_ctrl;
    localparam TW = 24;
    localparam [TW-1:0] TOUT = 100;
    localparam [1:0] B_START = 2'd0, B_RSTART = 2'd1, B_BIT = 2'd2, B_STOP = 2'd3;
    localparam [1:0] BE_NONE = 2'd0, BE_TOUT = 2'd1, BE_ARB = 2'd2;
    // command bits, as in the CMD register
    localparam [5:0] STA = 6'd1, STO = 6'd2, WR = 6'd4, RD = 6'd8, NACK = 6'd16, REC = 6'd32;
    // events {REC_FAIL, REC_DONE, BUS_STUCK, TIMEOUT, ARB_LOST, NACK, DONE}
    localparam [6:0] V_DONE = 7'h01, V_NACK = 7'h02, V_ARB = 7'h04, V_TOUT = 7'h08,
                     V_STUCK = 7'h10, V_RDONE = 7'h20, V_RFAIL = 7'h40;
    localparam LAT = 4;

    reg clk = 1'b0;
    always #10 clk = ~clk;
    reg        rst_n = 1'b0, srst = 1'b0, go = 1'b0, auto_rec = 1'b0;
    reg  [5:0] c = 6'd0;
    reg  [7:0] txd = 8'd0;
    wire [7:0] rxd;
    wire       busy, own, rx_nack;
    wire       ev_done, ev_nack, ev_arb, ev_tout, ev_stuck, ev_rdone, ev_rfail;
    wire [1:0] be_cmd;
    wire       be_valid, be_wbit, be_chk;
    reg        be_done = 1'b0, be_rbit = 1'b1;
    reg  [1:0] be_err = BE_NONE;
    reg        bus_free = 1'b1, stuck = 1'b0, scl = 1'b1, sda = 1'b1;

    i2c_byte_ctrl #(.TW(TW)) dut (
        .clk(clk), .rst_n(rst_n), .srst(srst), .tout(TOUT),
        .go(go), .c_sta(c[0]), .c_sto(c[1]), .c_wr(c[2]), .c_rd(c[3]), .c_nack(c[4]),
        .c_rec(c[5]), .auto_rec(auto_rec), .txd(txd), .rxd(rxd),
        .busy(busy), .own(own), .rx_nack(rx_nack),
        .ev_done(ev_done), .ev_nack(ev_nack), .ev_arb(ev_arb), .ev_tout(ev_tout),
        .ev_stuck(ev_stuck), .ev_rdone(ev_rdone), .ev_rfail(ev_rfail),
        .be_cmd(be_cmd), .be_valid(be_valid), .be_wbit(be_wbit), .be_chk(be_chk),
        .be_done(be_done), .be_rbit(be_rbit), .be_err(be_err),
        .bus_free(bus_free), .stuck(stuck), .scl(scl), .sda(sda)
    );

    // ---- stand-in bit engine -----------------------------------------------------
    // Knobs set by the tests:
    //   rx_byte    : byte the target sends on a read (MSB first)
    //   ack_val    : ACK bit the target answers after a written byte, 1 = NACK
    //   arb_at     : written data bit (0..7) where another master wins, -1 = never
    //   tout_at    : bit (0..7 data, 8 = ACK) that ends in a bit engine TIMEOUT, -1 = never
    //   stop_ok_at : STOP attempt (1-based, per command) that sees SDA rise, 0 = never
    // Per command it counts the primitives of each kind, keeps the written bits in wbits
    // and the ACK bit the core sent after a read in ack_sent.
    reg [7:0] rx_byte = 8'h00, wbits = 8'h00;
    reg       ack_val = 1'b0, ack_sent = 1'b1, wr_byte = 1'b0;
    integer   arb_at = -1, tout_at = -1, stop_ok_at = 1;
    integer   n_sta = 0, n_rsta = 0, n_bit = 0, n_stop = 0, kb = 0;
    reg [1:0] pc, e;
    reg       pw, pk, r;

    initial forever begin
        @(posedge clk);
        if (be_valid === 1'b1) begin
            pc = be_cmd; pw = be_wbit; pk = be_chk;
            r  = 1'b1;   e  = BE_NONE;
            case (pc)
            B_START, B_RSTART: begin
                if (pc == B_START) n_sta = n_sta + 1;
                else               n_rsta = n_rsta + 1;
                kb = 0;
            end
            B_BIT: begin
                n_bit = n_bit + 1;
                if (kb < 8) begin
                    wr_byte = pk;                    // chk = 1 only on written data bits
                    if (pk) begin
                        wbits = {wbits[6:0], pw};
                        r = pw;
                        if (kb == arb_at) begin r = 1'b0; e = BE_ARB; end
                    end else
                        r = rx_byte[7 - kb];
                end else if (wr_byte)                // ACK slot after a written byte
                    r = ack_val;
                else begin                           // ACK slot after a read byte
                    ack_sent = pw;
                    r = pw;
                end
                if (kb == tout_at) e = BE_TOUT;
                kb = kb + 1;
            end
            default: begin                           // B_STOP
                n_stop = n_stop + 1;
                r = (stop_ok_at != 0) && (n_stop >= stop_ok_at);
            end
            endcase
            repeat (LAT) @(posedge clk);
            be_done <= 1'b1; be_rbit <= r; be_err <= e;
            @(posedge clk);
            be_done <= 1'b0; be_err <= BE_NONE;
        end
    end

    // ---- events seen during a command ---------------------------------------------
    reg [6:0] evs = 7'd0;
    always @(posedge clk) evs = evs | {ev_rfail, ev_rdone, ev_stuck, ev_tout, ev_arb, ev_nack, ev_done};

    // ---- bookkeeping -------------------------------------------------------------
    integer errors = 0, ntests = 0, fails_before, guard, n;

    task check(input cond, input [8*72-1:0] msg);
        if (!cond) begin
            errors = errors + 1;
            $display("  [FAIL] %0t ns: %0s", $realtime, msg);
        end
    endtask

    task check_ev(input [6:0] want, input [8*60-1:0] msg);
        if (evs !== want) begin
            errors = errors + 1;
            $display("  [FAIL] %0t ns: %0s: events %b, expected %b", $realtime, msg, evs, want);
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

    // pulse go with a command; clear the per-command counters
    task start_cmd(input [5:0] cc, input [7:0] d);
        begin
            @(negedge clk);
            c = cc; txd = d; go = 1'b1;
            evs = 7'd0; wbits = 8'd0; kb = 0;
            n_sta = 0; n_rsta = 0; n_bit = 0; n_stop = 0;
            @(negedge clk);
            go = 1'b0;
        end
    endtask

    task wait_idle;
        begin
            guard = 0;
            while (busy && guard < 20000) begin
                @(negedge clk);
                guard = guard + 1;
            end
            check(!busy, "the command ends");
            @(posedge clk); #1;                      // last event reaches evs
        end
    endtask

    task cmd(input [5:0] cc, input [7:0] d);
        begin
            start_cmd(cc, d);
            wait_idle;
        end
    endtask

    task bus(input f, input s, input cl, input da);
        begin
            @(negedge clk);
            bus_free = f; stuck = s; scl = cl; sda = da;
        end
    endtask

    task arb_case(input integer k);
        begin
            arb_at = k;
            cmd(STA | WR, 8'hFF);
            arb_at = -1;
            check_ev(V_ARB, "ARB_LOST only");
            check(n_bit == k + 1, "no more bits after the lost one");
            check(n_stop == 0 && !own, "no STOP, bus given up");
        end
    endtask

    initial begin
        $display("tb_i2c_byte_ctrl: byte controller, BYT-01..BYT-15");
        #55 rst_n = 1'b1;
        repeat (3) @(posedge clk);
        #1;

        begin_test("BYT-01 reset: idle, bus not held, no request to the bit engine, no event");
        check(!busy && !own && !be_valid && evs == 7'd0, "idle after reset");
        end_test;

        begin_test("BYT-02 STA+WR on a free bus, target ACKs: START, 8 bits MSB first, DONE");
        cmd(STA | WR, 8'hA5);
        check(n_sta == 1 && n_rsta == 0, "one START, not a repeated START");
        check(n_bit == 9 && wbits == 8'hA5, "8 data bits MSB first, then the ACK bit");
        check(n_stop == 0, "no STOP");
        check_ev(V_DONE, "DONE only");
        check(own && !rx_nack, "core holds the bus, RX_NACK = 0");
        end_test;

        begin_test("BYT-03 WR keeps the bus, WR+STO ends with a STOP");
        cmd(WR, 8'h3C);
        check(n_sta == 0 && n_bit == 9 && wbits == 8'h3C, "WR: no START, one byte and ACK");
        check_ev(V_DONE, "WR: DONE only");
        check(own, "WR: bus still held");
        cmd(WR | STO, 8'h01);
        check(wbits == 8'h01 && n_stop == 1, "WR+STO: byte, then one STOP");
        check_ev(V_DONE, "WR+STO: DONE only");
        check(!own, "WR+STO: bus given up");
        end_test;

        begin_test("BYT-04 RD sends ACK, RD+NACK+STO sends NACK and a STOP");
        cmd(STA | WR, 8'h11);
        check_ev(V_DONE, "address: DONE");
        rx_byte = 8'h96;
        cmd(RD, 8'h00);
        check(rxd == 8'h96, "RD: byte read MSB first");
        check(ack_sent == 1'b0, "RD: ACK sent");
        check_ev(V_DONE, "RD: DONE only");
        check(own, "RD: bus still held");
        rx_byte = 8'h5A;
        cmd(RD | NACK | STO, 8'h00);
        check(rxd == 8'h5A, "RD+NACK+STO: byte read");
        check(ack_sent == 1'b1, "RD+NACK+STO: NACK sent");
        check(n_stop == 1, "RD+NACK+STO: one STOP");
        check_ev(V_DONE, "RD+NACK+STO: DONE only");
        check(!own, "bus given up");
        end_test;

        begin_test("BYT-05 STA while holding the bus is a repeated START; STO alone is just a STOP");
        cmd(STA | WR, 8'h10);
        cmd(STA | WR, 8'h11);
        check(n_rsta == 1 && n_sta == 0, "repeated START");
        check_ev(V_DONE, "STA+WR: DONE only");
        cmd(STO, 8'h00);
        check(n_stop == 1 && n_bit == 0, "STO: one STOP, no bits");
        check_ev(V_DONE, "STO: DONE only");
        check(!own, "bus given up");
        end_test;

        begin_test("BYT-06 NACK after WR: the core sends the STOP itself, DONE + NACK");
        ack_val = 1'b1;
        cmd(STA | WR, 8'h20);
        ack_val = 1'b0;
        check(n_stop == 1, "STOP without STO");
        check_ev(V_DONE | V_NACK, "DONE and NACK");
        check(!own && rx_nack, "bus given up, RX_NACK = 1");
        end_test;

        begin_test("BYT-07 arbitration lost at data bit 0, 3 and 7: ARB_LOST, no STOP");
        arb_case(0);
        arb_case(3);
        arb_case(7);
        end_test;

        begin_test("BYT-08 bit engine TIMEOUT on the ACK bit: TIMEOUT only, bus given up");
        tout_at = 8;
        cmd(STA | WR, 8'h22);
        tout_at = -1;
        check_ev(V_TOUT, "TIMEOUT only");
        check(n_stop == 0 && !own, "no STOP, bus given up");
        end_test;

        begin_test("BYT-09 STOP that SDA never follows: ARB_LOST, not DONE");
        cmd(STA | WR, 8'h30);
        stop_ok_at = 0;
        cmd(STO, 8'h00);
        stop_ok_at = 1;
        check_ev(V_ARB, "ARB_LOST only");
        check(!own, "bus given up");
        end_test;

        begin_test("BYT-10 STA on a busy bus: waits, starts once the bus is free");
        bus(1'b0, 1'b0, 1'b1, 1'b1);
        fork
            cmd(STA | WR, 8'h40);
            begin
                repeat (50) @(posedge clk);
                #1;
                check(busy && n_sta == 0, "no START while the bus is not free");
                bus(1'b1, 1'b0, 1'b1, 1'b1);
            end
        join
        check(n_sta == 1, "START once the bus is free");
        check_ev(V_DONE, "DONE only");
        cmd(STO, 8'h00);
        end_test;

        begin_test("BYT-11 bus stuck before START: SDA low gives BUS_STUCK, SCL low gives TIMEOUT");
        bus(1'b0, 1'b1, 1'b1, 1'b0);
        cmd(STA | WR, 8'h50);
        check_ev(V_STUCK, "SDA held low: BUS_STUCK only");
        check(n_sta == 0 && n_stop == 0, "no START, no recovery with AUTO_REC = 0");
        check(!own, "bus not held");
        bus(1'b0, 1'b1, 1'b0, 1'b1);
        cmd(STA | WR, 8'h50);
        check_ev(V_TOUT, "SCL held low: TIMEOUT only");
        check(n_sta == 0 && n_stop == 0, "no START, no recovery");
        end_test;

        begin_test("BYT-12 AUTO_REC = 1: BUS_STUCK, then recovery in the same command");
        auto_rec = 1'b1;
        stop_ok_at = 3;
        bus(1'b0, 1'b1, 1'b1, 1'b0);
        cmd(STA | WR, 8'h60);
        check_ev(V_STUCK | V_RDONE, "BUS_STUCK and REC_DONE");
        check(n_stop == 3 && n_sta == 0, "stops at the third STOP attempt, no START");
        auto_rec = 1'b0;
        stop_ok_at = 1;
        bus(1'b1, 1'b0, 1'b1, 1'b1);
        end_test;

        begin_test("BYT-13 RECOVER: stops as soon as SDA rises, REC_FAIL after 9 attempts");
        stop_ok_at = 5;
        cmd(REC, 8'h00);
        check_ev(V_RDONE, "SDA rises at attempt 5: REC_DONE only");
        check(n_stop == 5, "five attempts");
        stop_ok_at = 9;
        cmd(REC, 8'h00);
        check_ev(V_RDONE, "SDA rises at attempt 9: REC_DONE only");
        check(n_stop == 9, "nine attempts");
        stop_ok_at = 0;
        cmd(REC, 8'h00);
        check_ev(V_RFAIL, "SDA never rises: REC_FAIL only");
        check(n_stop == 9, "gives up after nine attempts");
        stop_ok_at = 1;
        cmd(STA | WR, 8'h61);
        cmd(REC, 8'h00);
        check_ev(V_RDONE, "RECOVER while holding the bus: REC_DONE");
        check(!own, "RECOVER gives up the bus");
        end_test;

        begin_test("BYT-14 CPU silent while the core holds the bus: STOP after TIMEOUT, TIMEOUT only");
        cmd(STA | WR, 8'h70);
        @(negedge clk);
        evs = 7'd0; n_stop = 0;
        n = 0;
        while (!busy && n < TOUT + 50) begin
            @(negedge clk);
            n = n + 1;
        end
        check(busy, "the core starts a STOP by itself");
        check(n >= TOUT - 5, "not before TIMEOUT cycles of silence");
        wait_idle;
        check(n_stop == 1, "one STOP");
        check_ev(V_TOUT, "TIMEOUT only");
        check(!own, "bus given up");
        end_test;

        begin_test("BYT-15 srst in the middle of a command: idle at once, no event, next command runs");
        start_cmd(STA | WR, 8'h80);
        repeat (10) @(posedge clk);
        @(negedge clk) srst = 1'b1;
        @(negedge clk) srst = 1'b0;
        #1;
        check(!busy && !own, "idle and bus given up right after srst");
        repeat (LAT + 5) @(posedge clk);
        #1;
        check(evs == 7'd0, "no event from the aborted command");
        cmd(STA | WR | STO, 8'h81);
        check_ev(V_DONE, "next command: DONE only");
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
