`timescale 1ns/1ps

module tb_i2c_bus_mon;

    reg clk = 1'b0;
    reg rst_n = 1'b1;

    reg [17:0] div = 18'd4;
    reg [23:0] tout = 24'd16;

    reg scl = 1'b1;
    reg sda = 1'b1;
    reg drive = 1'b0;

    wire busy;
    wire bus_free;
    wire stuck;

    integer fd;
    integer log_fd;
    integer case_count = 0;
    integer fail_count = 0;

    always #10 clk = ~clk;

    i2c_bus_mon dut (
        .clk(clk),
        .rst_n(rst_n),
        .div(div),
        .tout(tout),
        .scl(scl),
        .sda(sda),
        .drive(drive),
        .busy(busy),
        .bus_free(bus_free),
        .stuck(stuck)
    );

    task automatic steps(input integer count);
        repeat (count) @(negedge clk);
    endtask

    task automatic check(
        input logic [2:0] expected,
        input string description
    );
        logic [2:0] observed;
        string result;
        string log_line;

        observed = {busy, bus_free, stuck};
        case_count = case_count + 1;

        if (observed === expected) begin
            result = "PASS";
        end else begin
            result = "FAIL";
            fail_count = fail_count + 1;
        end

        log_line = $sformatf(
            "TC%02d %0d ns %s | rst_n=%b scl=%b sda=%b drive=%b | expected={busy,bus_free,stuck}=%03b observed=%03b | %s",
            case_count, $time, description, rst_n, scl, sda, drive,
            expected, observed, result
        );

        $display("%s", log_line);
        $fdisplay(log_fd, "%s", log_line);

        $fdisplay(
            fd,
            "TC%02d,%s,%0d,%b,%b,%b,%b,%b,%b,%b,%b,%s",
            case_count, description, $time, rst_n, scl, sda, drive,
            expected[2], expected[1], expected[0],
            observed[2], observed[1], observed[0], result
        );
    endtask

    task automatic assert_reset;
        rst_n = 1'b0;
        #1;
    endtask

    task automatic release_reset;
        @(negedge clk);
        rst_n = 1'b1;
    endtask

    initial begin
        fd = $fopen("results.csv", "w");
        if (!fd)
            $fatal(1, "Cannot create results.csv");

        log_fd = $fopen("simulation.log", "w");
        if (!log_fd)
            $fatal(1, "Cannot create simulation.log");

        $fdisplay(log_fd,
            "i2c_bus_mon simulation log | div=4 | tout=16 | clock period=20 ns");
        $fdisplay(log_fd,
            "Outputs use bit order {busy,bus_free,stuck}");
        $fdisplay(fd,
            "Case,Description,Time_ns,rst_n,scl,sda,drive,Expected_busy,Expected_bus_free,Expected_stuck,Observed_busy,Observed_bus_free,Observed_stuck,Result");

        $dumpfile("bus_mon.vcd");
        $dumpvars(0, tb_i2c_bus_mon);

        // TC01: Reset ban đầu
        assert_reset();
        check(3'b000, "initial asynchronous reset");

        release_reset();
        steps(1);

        // TC02-TC03: Xác nhận thời gian bus rỗi bằng 2*div = 8 chu kỳ
        steps(6);
        check(3'b000, "bus free guard before 2*div");

        steps(1);
        check(3'b010, "bus free after 2*div");

        // TC04: START, SDA xuống thấp khi SCL cao
        sda = 1'b0;
        steps(1);
        check(3'b100, "START sets busy");

        // TC05: SDA đổi khi SCL thấp không tạo STOP
        scl = 1'b0;
        sda = 1'b1;
        steps(1);
        check(3'b100, "SDA change with SCL low is not STOP");

        // TC06: STOP, SDA lên cao khi SCL cao
        sda = 1'b0;
        steps(1);
        scl = 1'b1;
        steps(1);
        sda = 1'b1;
        steps(1);
        check(3'b000, "STOP clears busy");

        // TC07: Bus trở về trạng thái rỗi
        steps(8);
        check(3'b010, "bus returns free after STOP");

        // TC08: Lõi đang điều khiển bus thì không báo stuck
        scl = 1'b0;
        drive = 1'b1;
        steps(20);
        check(3'b000, "own drive prevents stuck");

        // TC09-TC10: Timeout của thiết bị bên ngoài giữ SCL thấp
        drive = 1'b0;
        steps(15);
        check(3'b000, "external hold before timeout");

        steps(1);
        check(3'b001, "external hold reaches timeout");

        // TC11: Lõi bắt đầu điều khiển bus, stuck được xóa
        drive = 1'b1;
        steps(1);
        check(3'b000, "drive clears stuck");

        // TC12-TC13: Reset xảy ra khi busy đang bật
        drive = 1'b0;
        scl = 1'b1;
        sda = 1'b0;
        steps(1);
        check(3'b100, "START before reset during transaction");

        assert_reset();
        check(3'b000, "asynchronous reset clears busy");

        // Nhả reset và xác nhận bus rỗi trở lại
        sda = 1'b1;
        release_reset();
        steps(8);
        check(3'b010, "bus becomes free after reset");

        // TC14-TC17: Reset xảy ra khi stuck đang bật
        assert_reset();
        scl = 1'b0;
        sda = 1'b1;
        drive = 1'b0;
        release_reset();

        steps(15);
        check(3'b000, "held bus before timeout after reset");

        steps(1);
        check(3'b001, "held bus sets stuck after timeout");

        assert_reset();
        check(3'b000, "asynchronous reset clears stuck");

        // TC18: Sau reset, drive được bật thì không phát sinh stuck
        drive = 1'b1;
        release_reset();
        steps(1);
        check(3'b000, "drive after reset keeps outputs clear");

        // TC19-TC21: Phục hồi bus sau giao dịch thiếu STOP
        assert_reset();
        scl = 1'b1;
        sda = 1'b1;
        drive = 1'b0;
        release_reset();
        steps(1);

        sda = 1'b0;
        steps(1);
        check(3'b100, "START before idle recovery");

        scl = 1'b0;
        sda = 1'b1;
        steps(1);
        scl = 1'b1;

        steps(2500);
        check(3'b101, "idle counter reaches IDLE_CYC");

        steps(1);
        check(3'b011, "idle recovery clears busy");

        steps(1);
        check(3'b010, "free bus clears stuck");

        if (fail_count != 0) begin
            $fdisplay(log_fd, "FAIL: %0d of %0d checks failed",
                      fail_count, case_count);
            $fclose(fd);
            $fclose(log_fd);
            $fatal(1, "%0d of %0d functional checks failed",
                   fail_count, case_count);
        end

        $fdisplay(log_fd, "PASS: all %0d functional checks passed",
                  case_count);
        $display("PASS: all %0d functional checks passed", case_count);

        $fclose(fd);
        $fclose(log_fd);
        $finish;
    end

    initial begin
        #100000;
        $fatal(1, "Testbench watchdog expired");
    end

endmodule
