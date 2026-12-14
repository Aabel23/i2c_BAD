`timescale 1ns/1ps

module tb_i2c_byte_ctrl;

    localparam TW = 8;
    localparam E_TOUT = 2'd1;
    localparam E_ARB  = 2'd2;

    reg clk = 1'b0;
    reg rst_n = 1'b1;
    reg srst = 1'b0;
    reg [TW-1:0] tout = 8'd64;
    reg go = 1'b0;
    reg c_sta = 1'b0, c_sto = 1'b0, c_wr = 1'b0;
    reg c_rd = 1'b0, c_nack = 1'b0, c_rec = 1'b0;
    reg auto_rec = 1'b0;
    reg [7:0] txd = 8'h00;

    wire [7:0] rxd;
    wire busy, own, rx_nack;
    wire ev_done, ev_nack, ev_arb, ev_tout, ev_stuck, ev_rdone, ev_rfail;
    wire [1:0] be_cmd;
    wire be_valid, be_wbit, be_chk;

    reg be_done = 1'b0;
    reg be_rbit = 1'b0;
    reg [1:0] be_err = 2'b00;

    reg bus_free = 1'b1;
    reg stuck = 1'b0;
    reg scl = 1'b1;
    reg sda = 1'b1;

    reg [1:0] err_plan [0:63];
    reg rbit_plan [0:63];
    integer plan_index = 0;
    integer csv_fd, log_fd;
    integer case_count = 0, fail_count = 0;

    reg [17:0] expected_state;
    reg [17:0] observed_state;

    always #10 clk = ~clk;

    i2c_byte_ctrl #(.TW(TW)) dut (.*);

    // Mock bit engine: responds to each bit-engine request using the plan.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            be_done <= 1'b0;
            be_rbit <= 1'b0;
            be_err <= 2'b00;
        end else if (srst) begin
            be_done <= 1'b0;
            be_err <= 2'b00;
        end else begin
            be_done <= 1'b0;
            if (be_valid) begin
                be_done <= 1'b1;
                be_rbit <= rbit_plan[plan_index];
                be_err <= err_plan[plan_index];
                plan_index <= plan_index + 1;
            end
        end
    end

    task automatic clear_plan(input logic default_rbit);
        integer i;
        begin
            plan_index = 0;
            for (i = 0; i < 64; i = i + 1) begin
                rbit_plan[i] = default_rbit;
                err_plan[i] = 2'b00;
            end
        end
    endtask

    task automatic set_rbit(input integer index, input logic value);
        rbit_plan[index] = value;
    endtask

    task automatic set_error(input integer index, input logic [1:0] value);
        err_plan[index] = value;
    endtask

    task automatic pulse_go(
        input logic sta,
        input logic sto,
        input logic wr,
        input logic rd,
        input logic nack,
        input logic rec,
        input logic [7:0] data
    );
        begin
            @(negedge clk);
            c_sta=sta; c_sto=sto; c_wr=wr; c_rd=rd;
            c_nack=nack; c_rec=rec; txd=data; go=1'b1;
            @(negedge clk);
            go=1'b0;
        end
    endtask

    task automatic wait_terminal(output logic [6:0] events);
        integer i;
        reg found;
        begin
            found=1'b0;
            events=7'b0;
            for (i=0; i<500; i=i+1) begin
                @(negedge clk);
                events={ev_done,ev_nack,ev_arb,ev_tout,ev_stuck,ev_rdone,ev_rfail};
                if (events != 7'b0) begin
                    found=1'b1;
                    i=500;
                end
            end
            if (!found) $fatal(1,"Timed out waiting for terminal event");
        end
    endtask

    task automatic record_check(input logic [17:0] expected, input string description);
        string result;
        string line;
        begin
            observed_state = {
                ev_done,ev_nack,ev_arb,ev_tout,ev_stuck,ev_rdone,ev_rfail,
                busy,own,rx_nack,rxd
            };
            case_count=case_count+1;
            if (observed_state === expected) result="PASS";
            else begin result="FAIL"; fail_count=fail_count+1; end

            line=$sformatf(
                "TC%02d %0d ns %s | events={done,nack,arb,tout,stuck,rdone,rfail}=%07b busy=%b own=%b rx_nack=%b rxd=%02h | expected=%018b observed=%018b | %s",
                case_count,$time,description,
                observed_state[17:11],busy,own,rx_nack,rxd,
                expected,observed_state,result
            );
            $display("%s",line);
            $fdisplay(log_fd,"%s",line);
            $fdisplay(csv_fd,
                "TC%02d,%s,%0d,%07b,%b,%b,%b,%02h,%018b,%018b,%s",
                case_count,description,$time,observed_state[17:11],
                busy,own,rx_nack,rxd,expected,observed_state,result);
        end
    endtask

    task automatic run_command(
        input logic sta, sto, wr, rd, nack, rec,
        input logic [7:0] data,
        input logic [17:0] expected,
        input string description
    );
        logic [6:0] events;
        begin
            pulse_go(sta,sto,wr,rd,nack,rec,data);
            wait_terminal(events);
            record_check(expected,description);
        end
    endtask

    initial begin
        csv_fd=$fopen("results.csv","w");
        log_fd=$fopen("simulation.log","w");
        if (!csv_fd || !log_fd) $fatal(1,"Cannot create result files");

        $fdisplay(log_fd,"i2c_byte_ctrl test log | tout=64 cycles | mock bit-engine response");
        $fdisplay(log_fd,"Output event order={ev_done,ev_nack,ev_arb,ev_tout,ev_stuck,ev_rdone,ev_rfail}");
        $fdisplay(csv_fd,"Case,Description,Time_ns,Events,busy,own,rx_nack,rxd,Expected_state,Observed_state,Result");

        $dumpfile("i2c_byte_ctrl.vcd");
        $dumpvars(0,tb_i2c_byte_ctrl);

        rst_n=1'b0;
        #1;
        expected_state={7'b0,1'b0,1'b0,1'b0,8'h00};
        record_check(expected_state,"asynchronous reset initializes controller");
        @(negedge clk);
        rst_n=1'b1;
        cycles_unused();

        // Write byte, receive ACK, and issue STOP.
        clear_plan(1'b0);
        set_rbit(9,1'b0);  // ACK bit
        set_rbit(10,1'b1); // STOP: SDA rose
        run_command(1,1,1,0,0,0,8'hA5,
                    {7'b1000000,1'b0,1'b0,1'b0,8'h00},
                    "write byte with ACK and STOP");

        // Write byte, receive NACK, then controller sends STOP automatically.
        clear_plan(1'b0);
        set_rbit(9,1'b1);
        set_rbit(10,1'b1);
        run_command(1,0,1,0,0,0,8'h3C,
                    {7'b1100000,1'b0,1'b0,1'b1,8'h00},
                    "write NACK triggers automatic STOP");

        // Read byte 0xA5, send ACK, then STOP.
        clear_plan(1'b0);
        set_rbit(1,1); set_rbit(2,0); set_rbit(3,1); set_rbit(4,0);
        set_rbit(5,0); set_rbit(6,1); set_rbit(7,0); set_rbit(8,1);
        set_rbit(10,1);
        run_command(1,1,0,1,0,0,8'h00,
                    {7'b1000000,1'b0,1'b0,1'b1,8'hA5},
                    "read byte 0xA5, send ACK, and STOP");

        // Bit-engine arbitration error ends command and releases ownership.
        clear_plan(1'b0);
        set_error(1, E_ARB);
        run_command(1,0,1,0,0,0,8'h80,
                    {7'b0010000,1'b0,1'b0,1'b1,8'hA5},
                    "arbitration loss terminates command");

        // Bit-engine timeout ends command and releases ownership.
        clear_plan(1'b0);
        set_error(1, E_TOUT);
        run_command(1,0,1,0,0,0,8'h80,
                    {7'b0001000,1'b0,1'b0,1'b1,8'hA5},
                    "bit-engine timeout terminates command");

        // Recovery succeeds when STOP attempt observes SDA high.
        clear_plan(1'b1);
        run_command(0,0,0,0,0,1,8'h00,
                    {7'b0000010,1'b0,1'b0,1'b1,8'hA5},
                    "bus recovery succeeds on first STOP attempt");

        // Recovery fails after nine STOP attempts with SDA held low.
        clear_plan(1'b0);
        run_command(0,0,0,0,0,1,8'h00,
                    {7'b0000001,1'b0,1'b0,1'b1,8'hA5},
                    "bus recovery fails after nine attempts");

        if (fail_count==0) begin
            $fdisplay(log_fd,"PASS: all %0d checks passed",case_count);
            $display("PASS: all %0d checks passed",case_count);
        end else begin
            $fdisplay(log_fd,"FAIL: %0d of %0d checks failed",fail_count,case_count);
            $display("FAIL: %0d of %0d checks failed",fail_count,case_count);
        end
        $fclose(csv_fd);
        $fclose(log_fd);
        if (fail_count!=0) $fatal(1,"%0d checks failed",fail_count);
        $finish;
    end

    task automatic cycles_unused;
        @(negedge clk);
    endtask

    initial begin
        #200000;
        $fatal(1,"Testbench watchdog expired");
    end
endmodule
