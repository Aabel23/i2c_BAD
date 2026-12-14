`timescale 1ns/1ps

module tb_i2c_in_filt;

    localparam integer SYNC = 2;
    localparam integer FILT = 3;

    reg clk = 1'b0;
    reg rst_n = 1'b1;
    reg en = 1'b1;
    reg din = 1'b1;

    wire dout;

    integer csv_fd;
    integer log_fd;
    integer test_count = 0;
    integer fail_count = 0;

    always #10 clk = ~clk;

    i2c_in_filt #(
        .SYNC(SYNC),
        .FILT(FILT)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        .din(din),
        .dout(dout)
    );

    task automatic cycles(input integer count);
        repeat (count) @(negedge clk);
    endtask

    task automatic check(
        input logic expected,
        input string description
    );
        logic observed;
        string result;
        string line;

        observed = dout;
        test_count = test_count + 1;

        if (observed === expected) begin
            result = "PASS";
        end else begin
            result = "FAIL";
            fail_count = fail_count + 1;
        end

        line = $sformatf(
            "TC%02d %0d ns %s | rst_n=%b en=%b din=%b | expected=%b observed=%b | %s",
            test_count, $time, description,
            rst_n, en, din, expected, observed, result
        );

        $display("%s", line);
        $fdisplay(log_fd, "%s", line);

        $fdisplay(
            csv_fd,
            "TC%02d,%s,%0d,%b,%b,%b,%b,%b,%s",
            test_count, description, $time,
            rst_n, en, din, expected, observed, result
        );
    endtask

    task automatic apply_reset;
        rst_n = 1'b0;
        #1;
    endtask

    task automatic release_reset;
        @(negedge clk);
        rst_n = 1'b1;
    endtask

    initial begin
        csv_fd = $fopen("results.csv", "w");
        if (!csv_fd)
            $fatal(1, "Cannot create results.csv");

        log_fd = $fopen("simulation.log", "w");
        if (!log_fd)
            $fatal(1, "Cannot create simulation.log");

        $fdisplay(log_fd,
            "i2c_in_filt simulation | SYNC=%0d | FILT=%0d | clock period=20 ns",
            SYNC, FILT);
        $fdisplay(log_fd,
            "Each test compares expected dout with observed dout.");

        $fdisplay(csv_fd,
            "Case,Description,Time_ns,rst_n,en,din,Expected_dout,Observed_dout,Result");

        $dumpfile("i2c_in_filt.vcd");
        $dumpvars(0, tb_i2c_in_filt);

        // TC01: Reset bất đồng bộ đưa đầu ra về mức cao
        apply_reset();
        check(1'b1, "asynchronous reset sets dout high");

        // TC02: Giữ mức cao sau khi nhả reset
        din = 1'b1;
        release_reset();
        cycles(5);
        check(1'b1, "stable high input is passed");

        // TC03: Xung thấp ngắn hơn FILT bị loại bỏ
        din = 1'b0;
        cycles(2);
        din = 1'b1;
        cycles(8);
        check(1'b1, "short low glitch is rejected");

        // TC04: Mức thấp ổn định đủ lâu được chấp nhận
        din = 1'b0;
        cycles(8);
        check(1'b0, "qualified low level is accepted");

        // TC05: Xung cao ngắn khi đầu ra đang thấp bị loại bỏ
        din = 1'b1;
        cycles(2);
        din = 1'b0;
        cycles(8);
        check(1'b0, "short high glitch is rejected");

        // TC06: Mức cao ổn định đủ lâu được chấp nhận
        din = 1'b1;
        cycles(8);
        check(1'b1, "qualified high level is accepted");

        // TC07: Tắt lọc, đầu ra theo mức đã đồng bộ
        en = 1'b0;
        din = 1'b0;
        cycles(SYNC + 2);
        check(1'b0, "filter disabled passes synchronized low");

        // TC08: Bypass tiếp tục theo tín hiệu đã đồng bộ lên cao
        din = 1'b1;
        cycles(SYNC + 2);
        check(1'b1, "filter disabled passes synchronized high");

        // TC09: Bật lọc lại và xác nhận mức thấp ổn định
        en = 1'b1;
        din = 1'b0;
        cycles(8);
        check(1'b0, "filter re-enabled and low is qualified");

        // TC10: Reset trong lúc đầu vào đang chuyển mức
        din = 1'b1;
        cycles(2);
        apply_reset();
        check(1'b1, "reset clears pending qualification");

        // TC11: Sau reset, mức cao ổn định vẫn được duy trì
        din = 1'b1;
        release_reset();
        cycles(5);
        check(1'b1, "stable high after reset");

        // Kết thúc và ghi tổng kết vào log
        if (fail_count == 0) begin
            $fdisplay(log_fd,
                "PASS: all %0d test cases passed", test_count);
            $display("PASS: all %0d test cases passed", test_count);
        end else begin
            $fdisplay(log_fd,
                "FAIL: %0d of %0d test cases failed",
                fail_count, test_count);
            $display("FAIL: %0d of %0d test cases failed",
                     fail_count, test_count);
        end

        $fclose(csv_fd);
        $fclose(log_fd);

        if (fail_count != 0)
            $fatal(1, "%0d test cases failed", fail_count);

        $finish;
    end

    initial begin
        #100000;
        $fatal(1, "Testbench watchdog expired");
    end

endmodule
