// Unit testbench for rtl/i2c_bus_mon.v. The testbench drives the filtered levels scl and
// sda and the core's drive flag directly. Small DIV, TIMEOUT and IDLE_CYC keep it short.
//   MON-01 reset: not busy; bus_free only after 2 x DIV cycles of high lines
//   MON-02 START sets busy, SDA changes while SCL is low do not, STOP clears it
//   MON-03 after a STOP, bus_free comes exactly 2 x DIV cycles later
//   MON-04 a transfer aborted without STOP: busy clears after IDLE_CYC idle cycles
//   MON-05 SDA or SCL held low by somebody else: stuck after TIMEOUT cycles
//   MON-06 the core driving a line restarts the stuck count; a free bus clears stuck
`timescale 1ns/1ps
module tb_i2c_bus_mon;
    localparam DW = 18, TW = 24, IDLE = 40;
    localparam [DW-1:0] DIV  = 10;
    localparam [TW-1:0] TOUT = 60;

    reg clk = 1'b0;
    always #10 clk = ~clk;
    reg  rst_n = 1'b0, scl = 1'b1, sda = 1'b1, drive = 1'b0;
    wire busy, bus_free, stuck;

    i2c_bus_mon #(.DW(DW), .TW(TW), .IDLE_CYC(IDLE)) dut (
        .clk(clk), .rst_n(rst_n), .div(DIV), .tout(TOUT),
        .scl(scl), .sda(sda), .drive(drive),
        .busy(busy), .bus_free(bus_free), .stuck(stuck)
    );

    integer errors = 0, ntests = 0, fails_before, n;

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

    task cyc(input integer k);
        begin
            repeat (k) @(posedge clk);
            #1;
        end
    endtask

    // change the lines between clock edges
    task lines(input c, input d);
        begin
            @(negedge clk);
            scl = c; sda = d;
        end
    endtask

    // both lines high, no transfer, bus_free settled
    task idle_bus;
        begin
            lines(1'b1, 1'b1); drive = 1'b0;
            cyc(IDLE + 2 * DIV + 5);
        end
    endtask

    // clocks until bus_free is 1, at most lim
    task until_free(input integer lim, output integer k);
        begin
            k = 0;
            while (!bus_free && k < lim) begin
                @(posedge clk); #1;
                k = k + 1;
            end
        end
    endtask

    initial begin
        $display("tb_i2c_bus_mon: bus monitor, MON-01..MON-06");
        #55 rst_n = 1'b1;
        #1;

        begin_test("MON-01 reset: not busy, bus_free after 2 x DIV cycles of high lines");
        check(!busy && !stuck, "busy = 0 and stuck = 0 after reset");
        check(!bus_free, "bus_free = 0 right after reset");
        until_free(100, n);
        check(n >= 2 * DIV - 1 && n <= 2 * DIV + 1, "bus_free after about 2 x DIV cycles");
        end_test;

        begin_test("MON-02 START sets busy, SDA changes while SCL is low do not, STOP clears it");
        idle_bus;
        lines(1'b1, 1'b0); cyc(2);                  // START
        check(busy, "busy = 1 after a START");
        check(!bus_free, "bus_free = 0 while busy");
        lines(1'b0, 1'b0); cyc(3);
        lines(1'b0, 1'b1); cyc(3);                  // data bits: SDA moves with SCL low
        lines(1'b1, 1'b1); cyc(3);
        lines(1'b0, 1'b1); cyc(3);
        lines(1'b0, 1'b0); cyc(3);
        check(busy, "busy stays 1 through data bits");
        lines(1'b1, 1'b0); cyc(3);
        lines(1'b1, 1'b1); cyc(2);                  // STOP
        check(!busy, "busy = 0 after a STOP");
        end_test;

        begin_test("MON-03 after a STOP, bus_free comes 2 x DIV cycles later");
        idle_bus;
        lines(1'b1, 1'b0); cyc(3);
        lines(1'b0, 1'b0); cyc(3);
        lines(1'b1, 1'b0); cyc(3);
        lines(1'b1, 1'b1);                          // STOP
        until_free(100, n);
        check(n == 2 * DIV, "bus_free exactly 2 x DIV cycles after the STOP");
        end_test;

        begin_test("MON-04 transfer aborted without STOP: busy clears after IDLE_CYC idle cycles");
        idle_bus;
        lines(1'b1, 1'b0); cyc(3);                  // START
        lines(1'b0, 1'b0); cyc(3);
        lines(1'b0, 1'b1); cyc(3);                  // SDA released while SCL is low: no STOP
        lines(1'b1, 1'b1);
        cyc(IDLE - 2);
        check(busy, "busy still 1 before IDLE_CYC idle cycles");
        cyc(4);
        check(!busy, "busy = 0 after IDLE_CYC idle cycles");
        end_test;

        begin_test("MON-05 SDA or SCL held low by somebody else: stuck after TIMEOUT cycles");
        idle_bus;
        lines(1'b1, 1'b0);                          // SDA held low, SCL high
        cyc(TOUT - 2);
        check(!stuck, "SDA low: stuck = 0 before TIMEOUT");
        cyc(5);
        check(stuck, "SDA low: stuck = 1 after TIMEOUT");
        idle_bus;
        check(!stuck, "free bus clears stuck");
        lines(1'b0, 1'b1);                          // SCL held low
        cyc(TOUT - 2);
        check(!stuck, "SCL low: stuck = 0 before TIMEOUT");
        cyc(5);
        check(stuck, "SCL low: stuck = 1 after TIMEOUT");
        end_test;

        begin_test("MON-06 the core driving a line restarts the count; a free bus clears stuck");
        idle_bus;
        lines(1'b1, 1'b0);
        cyc(TOUT / 2);
        drive = 1'b1; cyc(3);                       // the core pulls a line itself
        drive = 1'b0;
        cyc(TOUT - 2);
        check(!stuck, "count restarted by drive: stuck = 0 before TIMEOUT");
        cyc(5);
        check(stuck, "stuck = 1 TIMEOUT cycles after drive ended");
        lines(1'b1, 1'b1);                          // released: STOP, then bus free
        cyc(2 * DIV + 3);
        check(!stuck && bus_free, "bus free again: stuck = 0");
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
