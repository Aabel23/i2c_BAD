`timescale 1ns/1ps

module tb_i2c_apb_regs;

    localparam PW = 16;
    localparam TW = 24;
    localparam MIN_PRESCALE = 4;

    reg clk = 1'b0;
    reg rst_n = 1'b1;

    reg psel = 1'b0;
    reg penable = 1'b0;
    reg pwrite = 1'b0;
    reg [7:0] paddr = 8'h00;
    reg [31:0] pwdata = 32'h0;

    wire [31:0] prdata;
    wire pready;
    wire pslverr;
    wire irq;

    wire flt_en;
    wire auto_rec;
    wire srst;
    wire [PW+1:0] div;
    wire [TW-1:0] tout;
    wire [7:0] txd;
    wire go;

    reg [7:0] rxd = 8'h00;
    reg busy = 1'b0;
    reg own = 1'b0;
    reg bus_busy = 1'b0;
    reg rx_nack = 1'b0;
    reg scl = 1'b1;
    reg sda = 1'b1;
    reg [6:0] ev = 7'b0;

    integer case_count = 0;
    integer fail_count = 0;
    integer log_fd;
    integer csv_fd;

    always #10 clk = ~clk;

    i2c_apb_regs #(
        .PW(PW),
        .TW(TW),
        .MIN_PRESCALE(MIN_PRESCALE)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .psel(psel),
        .penable(penable),
        .pwrite(pwrite),
        .paddr(paddr),
        .pwdata(pwdata),
        .prdata(prdata),
        .pready(pready),
        .pslverr(pslverr),
        .irq(irq),
        .flt_en(flt_en),
        .auto_rec(auto_rec),
        .srst(srst),
        .div(div),
        .tout(tout),
        .txd(txd),
        .go(go),
        .rxd(rxd),
        .busy(busy),
        .own(own),
        .bus_busy(bus_busy),
        .rx_nack(rx_nack),
        .scl(scl),
        .sda(sda),
        .ev(ev)
    );

    task automatic apb_write(
        input [7:0] address,
        input [31:0] data
    );
        begin
            @(negedge clk);
            psel = 1'b1;
            penable = 1'b0;
            pwrite = 1'b1;
            paddr = address;
            pwdata = data;

            @(negedge clk);
            penable = 1'b1;

            @(posedge clk);
            #1;

            @(negedge clk);
            psel = 1'b0;
            penable = 1'b0;
            pwrite = 1'b0;
            paddr = 8'h00;
            pwdata = 32'h0;
        end
    endtask

    task automatic apb_read(
        input [7:0] address,
        output [31:0] data
    );
        begin
            @(negedge clk);
            psel = 1'b1;
            penable = 1'b0;
            pwrite = 1'b0;
            paddr = address;

            @(negedge clk);
            penable = 1'b1;

            #1;
            data = prdata;

            @(posedge clk);
            #1;

            @(negedge clk);
            psel = 1'b0;
            penable = 1'b0;
            paddr = 8'h00;
        end
    endtask

    task automatic record_result(
        input string description,
        input string expected,
        input string observed,
        input logic passed
    );
        string result;
        string line;
        begin
            case_count = case_count + 1;
            if (passed) result = "PASS";
            else begin
                result = "FAIL";
                fail_count = fail_count + 1;
            end
            line = $sformatf(
                "TC%02d %s | expected=%s observed=%s | %s",
                case_count, description, expected, observed, result
            );
            $display("%s", line);
            $fdisplay(log_fd, "%s", line);
            $fdisplay(csv_fd, "TC%02d,%s,%s,%s,%s",
                      case_count, description, expected, observed, result);
        end
    endtask

    task automatic expect_read(
        input [7:0] address,
        input [31:0] expected,
        input string description
    );
        reg [31:0] actual;
        begin
            apb_read(address, actual);
            record_result(
                description,
                $sformatf("%08h", expected),
                $sformatf("%08h", actual),
                actual === expected
            );
        end
    endtask

    task automatic expect_signal(
        input logic actual,
        input logic expected,
        input string description
    );
        begin
            record_result(
                description,
                $sformatf("%b", expected),
                $sformatf("%b", actual),
                actual === expected
            );
        end
    endtask

    task automatic check_cmd_go(
        input [5:0] command_bits,
        input logic expected_go,
        input string description
    );
        begin
            @(negedge clk);
            psel = 1'b1;
            penable = 1'b0;
            pwrite = 1'b1;
            paddr = 8'h14;
            pwdata = {26'd0, command_bits};

            @(negedge clk);
            penable = 1'b1;
            #1;

            record_result(
                description,
                $sformatf("%b", expected_go),
                $sformatf("%b", go),
                go === expected_go
            );

            @(posedge clk);
            #1;
            @(negedge clk);
            psel = 1'b0;
            penable = 1'b0;
            pwrite = 1'b0;
            paddr = 8'h00;
            pwdata = 32'h0;
        end
    endtask

    reg [31:0] read_value;

    initial begin
        log_fd = $fopen("simulation.log", "w");
        csv_fd = $fopen("results.csv", "w");
        if (!log_fd || !csv_fd)
            $fatal(1, "Cannot create simulation result files");

        $fdisplay(log_fd, "i2c_apb_regs simulation results");
        $fdisplay(csv_fd, "Case,Description,Expected,Observed,Result");

        rst_n = 1'b0;
        #1;
        rst_n = 1'b1;
        repeat (2) @(negedge clk);

        expect_signal(pready, 1'b1, "PREADY is always high");
        expect_signal(pslverr, 1'b0, "PSLVERR is always low");
        expect_signal(srst, 1'b1, "disabled controller asserts SRST");
        expect_read(8'h00, 32'h0000_0000, "CTRL reset value");
        expect_read(8'h04, 32'h0000_007C, "PRESCALE reset value");
        expect_read(8'h08, 32'h000F_4240, "TIMEOUT reset value");
        expect_read(8'h0C, 32'h0000_0000, "TXDATA reset value");
        expect_read(8'h1C, 32'h0000_0000, "FLAGS reset value");
        expect_read(8'h20, 32'h0000_0000, "INT_EN reset value");
        expect_read(8'h24, 32'h0000_0002, "VERSION value");
        expect_read(8'h28, 32'h0000_0000, "unmapped address reads zero");

        // Enable controller, filter, and automatic recovery.
        apb_write(8'h00, 32'h0000_000B);
        expect_read(8'h00, 32'h0000_000B, "CTRL write/read");
        expect_signal(srst, 1'b0, "EN deasserts SRST");

        // Prescaler below minimum is retained in the register but clamped in DIV.
        apb_write(8'h04, 32'h0000_0001);
        expect_read(8'h04, 32'h0000_0001, "PRESCALE stores programmed value");
        case_count = case_count + 1;
        if (div == 10)
            $display("TC%02d DIV clamps to 2*(MIN_PRESCALE+1) | observed=%0d | PASS",
                     case_count, div);
        else begin
            fail_count = fail_count + 1;
            $display("TC%02d DIV minimum clamp | expected=10 observed=%0d | FAIL",
                     case_count, div);
        end

        apb_write(8'h04, 32'h0000_0007);
        case_count = case_count + 1;
        if (div == 16)
            $display("TC%02d DIV follows programmed prescaler | observed=%0d | PASS",
                     case_count, div);
        else begin
            fail_count = fail_count + 1;
            $display("TC%02d DIV prescaler calculation | expected=16 observed=%0d | FAIL",
                     case_count, div);
        end

        // TIMEOUT zero writes are ignored.
        apb_write(8'h08, 32'h0000_0000);
        expect_read(8'h08, 32'h000F_4240, "TIMEOUT ignores zero write");
        apb_write(8'h08, 32'd100);
        expect_read(8'h08, 32'd100, "TIMEOUT accepts nonzero write");

        // TXDATA is readable/writable; RXDATA is read-only.
        apb_write(8'h0C, 32'h0000_00A5);
        expect_read(8'h0C, 32'h0000_00A5, "TXDATA write/read");
        rxd = 8'h3C;
        expect_read(8'h10, 32'h0000_003C, "RXDATA reflects input");

        // STATUS bit layout: {SDA,SCL,RX_NACK,BUS_BUSY,BUSY}.
        busy = 1'b1;
        bus_busy = 1'b0;
        rx_nack = 1'b1;
        scl = 1'b1;
        sda = 1'b1;
        expect_read(8'h18, 32'h0000_001D, "STATUS fields");

        // Event bits become sticky, and W1C clears selected bits.
        busy = 1'b0;
        rx_nack = 1'b0;
        ev = 7'b0101010;
        @(negedge clk);
        @(negedge clk);
        ev = 7'b0;
        expect_read(8'h1C, 32'h0000_002A, "event flags are latched");

        apb_write(8'h1C, 32'h0000_000A);
        expect_read(8'h1C, 32'h0000_0020, "W1C clears selected flags");

        // IRQ follows FLAGS & INT_EN.
        apb_write(8'h20, 32'h0000_0020);
        expect_signal(irq, 1'b1, "IRQ asserts for enabled pending flag");
        apb_write(8'h1C, 32'h0000_0020);
        expect_signal(irq, 1'b0, "IRQ clears after pending flag is cleared");

        // Legal command requires EN and a legal bit pattern.
        check_cmd_go(6'h05, 1'b1, "STA+WR command accepted");
        expect_read(8'h1C, 32'h0000_0000, "legal command does not set CMD_REJ");

        // Illegal command sets CMD_REJ and does not assert GO.
        check_cmd_go(6'h01, 1'b0, "illegal command is rejected");
        expect_read(8'h1C, 32'h0000_0080, "CMD_REJ flag is set");
        apb_write(8'h1C, 32'h0000_0080);

        // Busy blocks command acceptance.
        busy = 1'b1;
        check_cmd_go(6'h05, 1'b0, "BUSY blocks command");
        busy = 1'b0;
        apb_write(8'h1C, 32'h0000_0080);

        // WR without STA is accepted only when this core owns the bus.
        own = 1'b0;
        check_cmd_go(6'h04, 1'b0, "WR without ownership is rejected");
        own = 1'b1;
        check_cmd_go(6'h04, 1'b1, "WR with ownership is accepted");

        // Soft reset is a pulse while EN remains set.
        apb_write(8'h00, 32'h0000_000F);
        expect_signal(srst, 1'b1, "SOFT_RST asserts SRST");
        repeat (2) @(negedge clk);
        expect_signal(srst, 1'b0, "SOFT_RST self-clears");

        if (fail_count == 0) begin
            $display("PASS: all %0d test cases passed", case_count);
            $fdisplay(log_fd, "PASS: all %0d test cases passed", case_count);
        end else begin
            $display("FAIL: %0d of %0d test cases failed",
                     fail_count, case_count);
            $fdisplay(log_fd, "FAIL: %0d of %0d test cases failed",
                      fail_count, case_count);
        end

        $fclose(log_fd);
        $fclose(csv_fd);
        if (fail_count != 0)
            $fatal(1, "APB register testbench failed");

        $finish;
    end

    initial begin
        #200000;
        $fatal(1, "Testbench watchdog expired");
    end

endmodule
