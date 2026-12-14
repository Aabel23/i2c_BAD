`timescale 1ns/1ps

module tb_i2c_bit_engine;

    localparam DW = 8;
    localparam TW = 8;
    localparam C_START = 2'd0;
    localparam C_RSTART = 2'd1;
    localparam C_BIT = 2'd2;
    localparam C_STOP = 2'd3;

    reg clk = 1'b0;
    reg rst_n = 1'b1;
    reg srst = 1'b0;
    reg [DW-1:0] div = 8'd4;
    reg [TW-1:0] tout = 8'd8;
    reg [1:0] cmd = 2'd0;
    reg cmd_valid = 1'b0;
    reg wbit = 1'b0;
    reg chk = 1'b0;
    reg ext_scl_low = 1'b0;
    reg ext_sda_low = 1'b0;

    wire done;
    wire rbit;
    wire [1:0] err;
    wire scl_oe;
    wire sda_oe;
    wire scl = ~(scl_oe | ext_scl_low);
    wire sda = ~(sda_oe | ext_sda_low);

    integer csv_fd;
    integer log_fd;
    integer case_count = 0;
    integer fail_count = 0;

    always #10 clk = ~clk;

    i2c_bit_engine #(
        .DW(DW),
        .TW(TW)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .srst(srst),
        .div(div),
        .tout(tout),
        .cmd(cmd),
        .cmd_valid(cmd_valid),
        .wbit(wbit),
        .chk(chk),
        .done(done),
        .rbit(rbit),
        .err(err),
        .scl(scl),
        .sda(sda),
        .scl_oe(scl_oe),
        .sda_oe(sda_oe)
    );

    task automatic cycles(input integer n);
        repeat (n) @(negedge clk);
    endtask

    task automatic record_check(
        input logic [5:0] expected,
        input string description
    );
        logic [5:0] observed;
        string result;
        string line;

        observed = {done, err, rbit, scl_oe, sda_oe};
        case_count = case_count + 1;

        if (observed === expected) begin
            result = "PASS";
        end else begin
            result = "FAIL";
            fail_count = fail_count + 1;
        end

        line = $sformatf(
            "TC%02d %0d ns %s | cmd=%b wbit=%b chk=%b ext_scl_low=%b ext_sda_low=%b | expected={done,err,rbit,scl_oe,sda_oe}=%06b observed=%06b | %s",
            case_count, $time, description, cmd, wbit, chk,
            ext_scl_low, ext_sda_low, expected, observed, result
        );

        $display("%s", line);
        $fdisplay(log_fd, "%s", line);
        $fdisplay(
            csv_fd,
            "TC%02d,%s,%0d,%02b,%b,%b,%b,%b,%06b,%06b,%s",
            case_count, description, $time, cmd, wbit, chk,
            ext_scl_low, ext_sda_low, expected, observed, result
        );
    endtask

    task automatic issue_and_check(
        input logic [1:0] command,
        input logic data_bit,
        input logic check_arb,
        input logic hold_scl_low,
        input logic hold_sda_low,
        input logic [5:0] expected,
        input string description
    );
        integer i;
        reg found_done;

        @(negedge clk);
        cmd = command;
        wbit = data_bit;
        chk = check_arb;
        ext_scl_low = hold_scl_low;
        ext_sda_low = hold_sda_low;
        cmd_valid = 1'b1;

        @(negedge clk);
        cmd_valid = 1'b0;

        found_done = 1'b0;
        for (i = 0; i < 100; i = i + 1) begin
            @(posedge clk);
            #1;
            if (done) begin
                found_done = 1'b1;
                i = 100;
            end
        end

        if (!found_done) begin
            $fatal(1, "Timeout waiting for done: %s", description);
        end

        record_check(expected, description);
    endtask

    initial begin
        csv_fd = $fopen("results.csv", "w");
        if (!csv_fd)
            $fatal(1, "Cannot create results.csv");

        log_fd = $fopen("simulation.log", "w");
        if (!log_fd)
            $fatal(1, "Cannot create simulation.log");

        $fdisplay(log_fd,
            "i2c_bit_engine simulation | div=4 | tout=8 | clock period=20 ns");
        $fdisplay(log_fd,
            "Result vector bit order: {done,err[1:0],rbit,scl_oe,sda_oe}");
        $fdisplay(csv_fd,
            "Case,Description,Time_ns,cmd,wbit,chk,ext_scl_low,ext_sda_low,Expected_vector_done_err_rbit_scloe_sdaoe,Observed_vector_done_err_rbit_scloe_sdaoe,Result");

        $dumpfile("i2c_bit_engine.vcd");
        $dumpvars(0, tb_i2c_bit_engine);

        // Reset and idle output checks
        rst_n = 1'b0;
        #1;
        record_check(6'b000100, "asynchronous reset releases both open-drain lines");
        @(negedge clk);
        rst_n = 1'b1;
        cycles(2);

        // START, then write 0, write 1, STOP, and repeated START
        issue_and_check(C_START, 1'b0, 1'b0, 1'b0, 1'b0,
                        6'b100111, "START pulls SDA low and ends with SCL low");
        issue_and_check(C_BIT, 1'b0, 1'b0, 1'b0, 1'b0,
                        6'b100011, "BIT transmits zero and samples SDA low");
        issue_and_check(C_BIT, 1'b1, 1'b1, 1'b0, 1'b0,
                        6'b100110, "BIT transmits one and samples SDA high");
        issue_and_check(C_STOP, 1'b0, 1'b0, 1'b0, 1'b0,
                        6'b100100, "STOP releases both lines and detects SDA high");
        issue_and_check(C_RSTART, 1'b0, 1'b0, 1'b0, 1'b0,
                        6'b100111, "repeated START completes with SCL low");

        // Arbitration loss: released 1 reads low while SCL is high
        issue_and_check(C_BIT, 1'b1, 1'b1, 1'b0, 1'b1,
                        6'b110100, "arbitration loss releases both lines");

        // Clock stretching timeout: external device holds SCL low
        issue_and_check(C_BIT, 1'b0, 1'b0, 1'b1, 1'b0,
                        6'b101100, "clock stretching timeout reports E_TOUT");

        // Software reset releases the bus and returns the engine to idle
        @(negedge clk);
        srst = 1'b1;
        @(negedge clk);
        srst = 1'b0;
        cycles(1);
        record_check(6'b000100, "soft reset returns engine to idle");

        if (fail_count == 0) begin
            $fdisplay(log_fd, "PASS: all %0d checks passed", case_count);
            $display("PASS: all %0d checks passed", case_count);
        end else begin
            $fdisplay(log_fd, "FAIL: %0d of %0d checks failed",
                      fail_count, case_count);
            $display("FAIL: %0d of %0d checks failed",
                     fail_count, case_count);
        end

        $fclose(csv_fd);
        $fclose(log_fd);

        if (fail_count != 0)
            $fatal(1, "%0d checks failed", fail_count);

        $finish;
    end

    initial begin
        #100000;
        $fatal(1, "Testbench watchdog expired");
    end

endmodule
