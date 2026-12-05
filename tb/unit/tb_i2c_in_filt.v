// Unit testbench for rtl/i2c_in_filt.v with the parameters of the core (SYNC = 2, FILT = 3,
// pclk 50 MHz). The testbench drives din directly and watches dout.
//   FLT-01 reset level
//   FLT-02 delay of a step: SYNC + FILT clocks with the filter on, SYNC + 1 with it off
//   FLT-03 filter on: pulses of 1 and 2 clocks are dropped, 3 and 4 pass with their width
//   FLT-04 filter off: every pulse passes
//   FLT-05 asynchronous spikes at every phase of pclk: 40 ns always dropped, 60 ns always pass
`timescale 1ns/1ps
module tb_i2c_in_filt;
    reg clk = 1'b0;
    always #10 clk = ~clk;
    reg  rst_n = 1'b0, en = 1'b1, din = 1'b1;
    wire dout;

    i2c_in_filt #(.SYNC(2), .FILT(3)) dut (.clk(clk), .rst_n(rst_n), .en(en), .din(din), .dout(dout));

    integer errors = 0, ntests = 0, fails_before, n, w, k, p;
    reg     v;

    task check(input cond, input [8*72-1:0] msg);
        if (!cond) begin
            errors = errors + 1;
            $display("  [FAIL] %0t ns: %0s", $realtime, msg);
        end
    endtask

    task check_w(input [8*24-1:0] what, input integer len, input integer got, input integer want);
        if (got != want) begin
            errors = errors + 1;
            $display("  [FAIL] %0t ns: %0s %0d: dout moved for %0d clocks, expected %0d",
                     $realtime, what, len, got, want);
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

    // set din to lv and wait until everything has settled
    task settle(input lv);
        begin
            @(negedge clk) din = lv;
            repeat (10) @(posedge clk);
            #1;
        end
    endtask

    // clocks from a step of din to lv until dout follows it
    task latency(input lv, output integer cyc);
        begin
            @(negedge clk) din = lv;
            cyc = 0;
            while (dout !== lv && cyc < 20) begin
                @(posedge clk); #1;
                cyc = cyc + 1;
            end
        end
    endtask

    // din leaves level lv for len whole clocks; width = clocks dout spent away from lv
    task pulse(input lv, input integer len, output integer width);
        integer j;
        begin
            width = 0;
            fork
                begin
                    @(negedge clk) din = ~lv;
                    repeat (len) @(negedge clk);
                    din = lv;
                end
                for (j = 0; j < 20; j = j + 1) begin
                    @(posedge clk); #1;
                    if (dout !== lv) width = width + 1;
                end
            join
        end
    endtask

    // a spike of len_ns starting ph ns after a rising pclk edge; width as in pulse()
    task spike(input lv, input integer ph, input integer len_ns, output integer width);
        integer j;
        begin
            width = 0;
            fork
                begin
                    @(posedge clk); #(ph);
                    din = ~lv;
                    #(len_ns);
                    din = lv;
                end
                for (j = 0; j < 20; j = j + 1) begin
                    @(posedge clk); #1;
                    if (dout !== lv) width = width + 1;
                end
            join
        end
    endtask

    initial begin
        $display("tb_i2c_in_filt: input synchronizer and glitch filter, FLT-01..FLT-05");
        #55 rst_n = 1'b1;
        repeat (3) @(posedge clk);
        #1;

        begin_test("FLT-01 reset: output high, as a released bus line");
        check(dout === 1'b1, "dout = 1 after reset");
        end_test;

        begin_test("FLT-02 delay: 5 clocks with the filter on, 3 with it off");
        en = 1'b1; settle(1'b1);
        latency(1'b0, n); check(n == 5, "filter on: falling step after SYNC + FILT = 5 clocks");
        settle(1'b0);
        latency(1'b1, n); check(n == 5, "filter on: rising step after 5 clocks");
        en = 1'b0; settle(1'b1);
        latency(1'b0, n); check(n == 3, "filter off: falling step after SYNC + 1 = 3 clocks");
        settle(1'b0);
        latency(1'b1, n); check(n == 3, "filter off: rising step after 3 clocks");
        end_test;

        begin_test("FLT-03 filter on: pulses of 1 and 2 clocks dropped, 3 and 4 pass, both polarities");
        en = 1'b1;
        for (p = 0; p < 2; p = p + 1) begin
            v = (p == 0);                    // first low pulses on a high line, then the reverse
            settle(v);
            for (k = 1; k <= 4; k = k + 1) begin
                pulse(v, k, w);
                check_w(v ? "low pulse, clocks" : "high pulse, clocks", k, w, (k >= 3) ? k : 0);
                settle(v);
            end
        end
        end_test;

        begin_test("FLT-04 filter off: pulses of 1 to 4 clocks all pass");
        en = 1'b0;
        settle(1'b1);
        for (k = 1; k <= 4; k = k + 1) begin
            pulse(1'b1, k, w);
            check_w("low pulse, clocks", k, w, k);
            settle(1'b1);
        end
        end_test;

        begin_test("FLT-05 filter on: 40 ns spikes dropped and 60 ns spikes pass at every phase");
        en = 1'b1;
        settle(1'b1);
        for (p = 1; p < 20; p = p + 1) begin
            spike(1'b1, p, 40, w); check_w("40 ns spike, phase ns", p, w, 0);
            settle(1'b1);
            spike(1'b1, p, 60, w); check(w == 3, "60 ns spike passes (three samples)");
            settle(1'b1);
        end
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
