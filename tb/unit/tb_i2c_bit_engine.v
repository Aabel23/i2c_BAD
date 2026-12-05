// Unit testbench for rtl/i2c_bit_engine.v. The testbench gives the commands itself and
// models the open-drain bus with no rise time: a line is low when the engine or the
// testbench (standing in for a target or another master) pulls it. DIV = 8 and
// TIMEOUT = 200 cycles keep it short.
//   BIT-01 reset            BIT-02 START            BIT-03 write bits
//   BIT-04 read, target ACK BIT-05 arbitration lost BIT-06 stretch < TIMEOUT
//   BIT-07 stretch > TIMEOUT                         BIT-08 STOP
//   BIT-09 STOP, SDA held   BIT-10 STOP, slow SDA   BIT-11 repeated START
//   BIT-12 clock synchronization                     BIT-13 srst mid-bit
`timescale 1ns/1ps
module tb_i2c_bit_engine;
    localparam DW = 18, TW = 24;
    localparam [DW-1:0] DIV  = 8;
    localparam [TW-1:0] TOUT = 200;
    localparam [1:0] C_START = 2'd0, C_RSTART = 2'd1, C_BIT = 2'd2, C_STOP = 2'd3;
    localparam [1:0] E_NONE = 2'd0, E_TOUT = 2'd1, E_ARB = 2'd2;

    reg clk = 1'b0;
    always #10 clk = ~clk;
    reg        rst_n = 1'b0, srst = 1'b0;
    reg  [1:0] cmd = C_START;
    reg        cmd_valid = 1'b0, wbit = 1'b1, chk = 1'b0;
    wire       done, rbit, scl_oe, sda_oe;
    wire [1:0] err;

    // open-drain bus
    reg  tb_scl_low = 1'b0, tb_sda_low = 1'b0;
    wire scl = ~(scl_oe | tb_scl_low);
    wire sda = ~(sda_oe | tb_sda_low);

    i2c_bit_engine #(.DW(DW), .TW(TW)) dut (
        .clk(clk), .rst_n(rst_n), .srst(srst), .div(DIV), .tout(TOUT),
        .cmd(cmd), .cmd_valid(cmd_valid), .wbit(wbit), .chk(chk),
        .done(done), .rbit(rbit), .err(err),
        .scl(scl), .sda(sda), .scl_oe(scl_oe), .sda_oe(sda_oe)
    );

    // ---- bus watch -------------------------------------------------------------
    integer  n_start = 0, n_stop = 0;
    realtime t_rise = 0, t_scl_fall = 0, t_sda_fall = 0, last_high = 0;
    reg      sda_at_rise = 1'b1;

    always @(negedge sda) begin
        t_sda_fall = $realtime;
        if (scl === 1'b1) n_start = n_start + 1;
    end
    always @(posedge sda) if (scl === 1'b1) n_stop = n_stop + 1;
    always @(posedge scl) begin
        t_rise      = $realtime;
        sda_at_rise = sda;
    end
    always @(negedge scl) begin
        t_scl_fall = $realtime;
        last_high  = $realtime - t_rise;
    end

    // ---- bookkeeping -------------------------------------------------------------
    integer    errors = 0, ntests = 0, fails_before, guard, ns, np;
    reg  [1:0] got_err;
    reg        got_rbit;
    realtime   t0, t_rel;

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

    // one primitive: pulse cmd_valid, wait for done, keep rbit and err
    task run(input [1:0] c, input w, input k);
        begin
            @(negedge clk);
            cmd = c; wbit = w; chk = k; cmd_valid = 1'b1;
            @(negedge clk);
            cmd_valid = 1'b0;
            guard = 0;
            while (done !== 1'b1 && guard < 20000) begin
                @(posedge clk); #1;
                guard = guard + 1;
            end
            check(done === 1'b1, "the command ends with done");
            got_rbit = rbit;
            got_err  = err;
        end
    endtask

    initial begin
        $display("tb_i2c_bit_engine: bit engine, BIT-01..BIT-13");
        #55 rst_n = 1'b1;
        repeat (3) @(posedge clk);
        #1;

        begin_test("BIT-01 reset: both lines released, no done");
        check(!scl_oe && !sda_oe && !done, "lines released, done = 0");
        end_test;

        begin_test("BIT-02 START: SDA falls while SCL is high, SCL low after tHD;STA, then held");
        ns = n_start;
        run(C_START, 1'b1, 1'b0);
        check(got_err == E_NONE, "no error");
        check(n_start == ns + 1, "one START on the bus");
        check(t_scl_fall - t_sda_fall >= DIV * 20, "tHD;STA at least DIV");
        check(scl_oe && sda_oe, "ends with SCL and SDA held low");
        end_test;

        begin_test("BIT-03 BIT write 0 and 1: SDA set while SCL is low, SCL high for DIV, rbit = bus");
        ns = n_start; np = n_stop;
        run(C_BIT, 1'b0, 1'b0);
        check(got_err == E_NONE && got_rbit == 1'b0, "write 0: no error, rbit = 0");
        check(sda_at_rise == 1'b0, "write 0: SDA low when SCL rises");
        check(last_high >= DIV * 20, "write 0: SCL high for at least DIV");
        check(scl_oe, "ends with SCL held low");
        run(C_BIT, 1'b1, 1'b1);
        check(got_err == E_NONE && got_rbit == 1'b1, "write 1, nobody pulls: no error, rbit = 1");
        check(sda_at_rise == 1'b1, "write 1: SDA high when SCL rises");
        check(n_start == ns && n_stop == np, "no START or STOP during data bits");
        end_test;

        begin_test("BIT-04 BIT read: SDA released, the target pulls it low, rbit = 0, no error");
        @(negedge clk) tb_sda_low = 1'b1;            // SCL is held low by the engine
        run(C_BIT, 1'b1, 1'b0);
        check(got_err == E_NONE && got_rbit == 1'b0, "ACK read: rbit = 0, no error");
        @(negedge clk) tb_sda_low = 1'b0;            // SCL still held low
        end_test;

        begin_test("BIT-05 BIT write 1 while another master sends 0: E_ARB, both lines released");
        @(negedge clk) tb_sda_low = 1'b1;
        run(C_BIT, 1'b1, 1'b1);
        check(got_err == E_ARB, "arbitration lost reported");
        check(!scl_oe && !sda_oe, "both lines released");
        @(negedge clk) tb_sda_low = 1'b0;
        repeat (5) @(posedge clk);
        end_test;

        begin_test("BIT-06 target stretches SCL 50 cycles (< TIMEOUT): high phase starts after it");
        run(C_START, 1'b1, 1'b0);
        @(negedge clk) tb_scl_low = 1'b1;
        fork
            run(C_BIT, 1'b1, 1'b0);
            begin
                repeat (50) @(posedge clk);
                @(negedge clk);
                t_rel = $realtime;
                tb_scl_low = 1'b0;
            end
        join
        check(got_err == E_NONE, "no error");
        check(t_rise >= t_rel, "SCL rose only after the target let go");
        check(last_high >= DIV * 20, "full SCL high time after the stretch");
        end_test;

        begin_test("BIT-07 SCL held low longer than TIMEOUT: E_TOUT, both lines released");
        @(negedge clk) tb_scl_low = 1'b1;
        t0 = $realtime;
        run(C_BIT, 1'b0, 1'b0);
        check(got_err == E_TOUT, "timeout reported");
        check(!scl_oe && !sda_oe, "both lines released");
        check($realtime - t0 >= TOUT * 20, "waited at least TIMEOUT cycles");
        @(negedge clk) tb_scl_low = 1'b0;
        repeat (5) @(posedge clk);
        end_test;

        begin_test("BIT-08 STOP: SDA rises while SCL is high, rbit = 1, both lines released");
        run(C_START, 1'b1, 1'b0);
        run(C_BIT, 1'b1, 1'b0);
        np = n_stop;
        run(C_STOP, 1'b0, 1'b0);
        check(got_err == E_NONE && got_rbit == 1'b1, "STOP seen: rbit = 1, no error");
        check(n_stop == np + 1, "one STOP on the bus");
        check(!scl_oe && !sda_oe, "both lines released");
        end_test;

        begin_test("BIT-09 STOP while somebody holds SDA low: no STOP on the bus, rbit = 0");
        run(C_START, 1'b1, 1'b0);
        @(negedge clk) tb_sda_low = 1'b1;
        np = n_stop;
        run(C_STOP, 1'b0, 1'b0);
        check(got_err == E_NONE && got_rbit == 1'b0, "SDA never rose: rbit = 0");
        check(n_stop == np, "no STOP on the bus");
        @(negedge clk) tb_sda_low = 1'b0;
        repeat (5) @(posedge clk);
        end_test;

        begin_test("BIT-10 STOP with a slow SDA rise inside tBUF: rbit = 1");
        run(C_START, 1'b1, 1'b0);
        @(negedge clk) tb_sda_low = 1'b1;
        fork
            run(C_STOP, 1'b0, 1'b0);
            begin
                @(negedge sda_oe);                   // the engine lets SDA go
                repeat (DIV / 2) @(posedge clk);
                @(negedge clk);
                tb_sda_low = 1'b0;                   // SDA rises half way through tBUF
            end
        join
        check(got_err == E_NONE && got_rbit == 1'b1, "late rise still counts: rbit = 1");
        end_test;

        begin_test("BIT-11 repeated START: START with SCL high, then SCL low; lost if SDA reads 0");
        run(C_START, 1'b1, 1'b0);
        run(C_BIT, 1'b1, 1'b0);
        ns = n_start;
        run(C_RSTART, 1'b1, 1'b0);
        check(got_err == E_NONE, "no error");
        check(n_start == ns + 1, "one START on the bus");
        check(scl_oe && sda_oe, "ends with SCL and SDA held low");
        @(negedge clk) tb_sda_low = 1'b1;            // another master holds SDA low
        run(C_RSTART, 1'b1, 1'b0);
        check(got_err == E_ARB, "SDA low before the repeated START: arbitration lost");
        check(!scl_oe && !sda_oe, "both lines released");
        @(negedge clk) tb_sda_low = 1'b0;
        repeat (5) @(posedge clk);
        end_test;

        begin_test("BIT-12 another master pulls SCL low in the high phase: the engine ends it early");
        run(C_START, 1'b1, 1'b0);
        fork
            run(C_BIT, 1'b1, 1'b0);
            begin
                @(posedge scl);
                repeat (2) @(posedge clk);
                @(negedge clk);
                tb_scl_low = 1'b1;
                repeat (2) @(posedge clk);
                #1;
                check(scl_oe, "engine pulls SCL low itself within 2 clocks");
                repeat (5) @(posedge clk);
                @(negedge clk);
                tb_scl_low = 1'b0;
            end
        join
        check(got_err == E_NONE, "no error");
        check(last_high < DIV * 20, "high phase shorter than DIV");
        end_test;

        begin_test("BIT-13 srst in the middle of a bit: both lines released, the next command runs");
        @(negedge clk);
        cmd = C_BIT; wbit = 1'b0; chk = 1'b0; cmd_valid = 1'b1;
        @(negedge clk);
        cmd_valid = 1'b0;
        repeat (3) @(posedge clk);
        @(negedge clk) srst = 1'b1;
        @(negedge clk) srst = 1'b0;
        #1;
        check(!scl_oe && !sda_oe && !done, "lines released, no done");
        repeat (5) @(posedge clk);
        run(C_STOP, 1'b0, 1'b0);
        check(got_err == E_NONE && got_rbit == 1'b1, "back to idle: a STOP runs normally");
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
