// Functional coverage of the RTL run, measured without touching the testbench:
// a second top-level module watches both cores through hierarchical names and,
// at the end, prints for each item the tests that hit it. RTL only (the netlist
// has no internal names). Run: tb/run_integration.sh (log: log/rtl/integration.log)
`timescale 1ns/1ps
module cov_i2c_master_top;
    localparam NI = 64;
    reg [31:0]    hit [0:NI-1];     // bit = test index (tb.ntests)
    reg [8*44:1]  name [0:NI-1];
    integer       n_items = 0, k, t, w, nhit;
    integer       wait_hi0 = 0, wait_hi1 = 0;

    initial for (k = 0; k < NI; k = k + 1) hit[k] = 32'd0;

    // tb.ntests -> TC number (TC-18 runs last, after TC-19..TC-22)
    localparam NT = 22;
    function integer tc(input integer idx);
        tc = (idx <= 17) ? idx : (idx == NT) ? 18 : idx + 1;
    endfunction

    // legal CMD patterns: without the bus (STA+WR[+STO], RECOVER) and with it held
    function any_pat(input [5:0] c);
        any_pat = (c == 6'h05) || (c == 6'h07) || (c == 6'h20);
    endfunction
    function own_pat(input [5:0] c);
        own_pat = (c == 6'h04) || (c == 6'h06) || (c == 6'h08) || (c == 6'h18) ||
                  (c == 6'h1A) || (c == 6'h02);
    endfunction

    task mark(input integer i, input cond);
        if (cond) hit[i][tb_i2c_master_top.ntests] = 1'b1;
    endtask

    `define C0 tb_i2c_master_top.dut0.u_ctrl
    `define C1 tb_i2c_master_top.dut1.u_ctrl
    `define B0 tb_i2c_master_top.dut0.u_bit
    `define B1 tb_i2c_master_top.dut1.u_bit
    `define R0 tb_i2c_master_top.dut0.u_regs
    `define R1 tb_i2c_master_top.dut1.u_regs
    `define M0 tb_i2c_master_top.dut0.u_mon

    // item names, in the order of the marks below
    initial begin
        name[0]  = "ctrl IDLE";            name[1]  = "ctrl FREE (wait bus free)";
        name[2]  = "ctrl START";           name[3]  = "ctrl BITS";
        name[4]  = "ctrl ACK";             name[5]  = "ctrl STOP";
        name[6]  = "ctrl REC";
        name[7]  = "bit IDLE";             name[8]  = "bit HDSTA";
        name[9]  = "bit HDDAT";            name[10] = "bit LOW";
        name[11] = "bit WAITHI";           name[12] = "bit HIGH";
        name[13] = "bit SUSTA";            name[14] = "bit PRESTO";
        name[15] = "bit SUSTO";            name[16] = "bit BUF";
        name[17] = "prim START";           name[18] = "prim RSTART";
        name[19] = "prim BIT";             name[20] = "prim STOP";
        name[21] = "flag DONE";            name[22] = "flag NACK";
        name[23] = "flag ARB_LOST";        name[24] = "flag TIMEOUT";
        name[25] = "flag BUS_STUCK";       name[26] = "flag REC_DONE";
        name[27] = "flag REC_FAIL";        name[28] = "flag CMD_REJ";
        name[29] = "cmd STA+WR";           name[30] = "cmd STA+WR+STO";
        name[31] = "cmd RECOVER";          name[32] = "cmd WR";
        name[33] = "cmd WR+STO";           name[34] = "cmd RD";
        name[35] = "cmd RD+NACK";          name[36] = "cmd RD+NACK+STO";
        name[37] = "cmd STO";
        name[38] = "rej: core busy";       name[39] = "rej: EN = 0";
        name[40] = "rej: illegal bits";    name[41] = "rej: needs bus, not held";
        name[42] = "clock stretch > 2 us"; name[43] = "clock sync (SCL low early)";
        name[44] = "arb lost on data bit"; name[45] = "arb lost at Sr setup";
        name[46] = "arb lost at STOP";     name[47] = "auto STOP after NACK";
        name[48] = "STOP by hold timeout"; name[49] = "BUS_BUSY cleared by idle";
        name[50] = "AUTO_REC FREE -> REC"; name[51] = "REC_DONE before 9th try";
        name[52] = "spike rejected (FLT)"; name[53] = "SOFT_RST while busy";
        name[54] = "TIMEOUT write 0 kept"; name[55] = "PRESCALE < 4 clamped";
        name[56] = "W1C and new event";    name[57] = "irq rises";
        name[58] = "irq falls";            name[59] = "unmapped addr access";
        name[60] = "read byte with ACK";   name[61] = "bit timeout (SCL low)";
        n_items  = 62;
    end

    always @(posedge tb_i2c_master_top.pclk) begin
        for (k = 0; k < 7; k = k + 1) begin
            mark(k, `C0.state == k); mark(k, `C1.state == k);
        end
        for (k = 0; k < 10; k = k + 1) begin
            mark(7 + k, `B0.state == k); mark(7 + k, `B1.state == k);
        end
        for (k = 0; k < 4; k = k + 1) begin
            mark(17 + k, `C0.be_valid && `C0.be_cmd == k); mark(17 + k, `C1.be_valid && `C1.be_cmd == k);
        end
        mark(21, `C0.ev_done  | `C1.ev_done);   mark(22, `C0.ev_nack  | `C1.ev_nack);
        mark(23, `C0.ev_arb   | `C1.ev_arb);    mark(24, `C0.ev_tout  | `C1.ev_tout);
        mark(25, `C0.ev_stuck | `C1.ev_stuck);  mark(26, `C0.ev_rdone | `C1.ev_rdone);
        mark(27, `C0.ev_rfail | `C1.ev_rfail);  mark(28, `R0.ev_rej   | `R1.ev_rej);
        // accepted commands (go pulse with the CMD pattern)
        for (w = 0; w < 2; w = w + 1) begin : cmds
            reg g; reg [5:0] c;
            g = w ? `R1.go : `R0.go;
            c = w ? `R1.c  : `R0.c;
            mark(29, g && c == 6'h05); mark(30, g && c == 6'h07); mark(31, g && c == 6'h20);
            mark(32, g && c == 6'h04); mark(33, g && c == 6'h06); mark(34, g && c == 6'h08);
            mark(35, g && c == 6'h18); mark(36, g && c == 6'h1A); mark(37, g && c == 6'h02);
        end
        // reasons for CMD_REJ (core 0)
        mark(38, `R0.ev_rej && `R0.en && `R0.busy);
        mark(39, `R0.ev_rej && !`R0.en);
        mark(40, `R0.ev_rej && `R0.en && !`R0.busy && !(any_pat(`R0.c) || own_pat(`R0.c)));
        mark(41, `R0.ev_rej && `R0.en && !`R0.busy && !`R0.own && own_pat(`R0.c));
        // someone else holds SCL low while the core waits for it (more than 100 cycles)
        wait_hi0 = (`B0.state == 4) ? wait_hi0 + 1 : 0;
        wait_hi1 = (`B1.state == 4) ? wait_hi1 + 1 : 0;
        mark(42, wait_hi0 > 100 || wait_hi1 > 100);
        mark(43, (`B0.state == 5 && !`B0.scl && `B0.cnt < `B0.div) || (`B1.state == 5 && !`B1.scl && `B1.cnt < `B1.div));
        mark(44, (`B0.state == 5 && `B0.ck && `B0.wb && !`B0.sda && `B0.scl && `B0.cnt < `B0.div) ||
                 (`B1.state == 5 && `B1.ck && `B1.wb && !`B1.sda && `B1.scl && `B1.cnt < `B1.div));
        mark(45, (`B0.state == 6 && `B0.cnt >= `B0.div && !`B0.sda) || (`B1.state == 6 && `B1.cnt >= `B1.div && !`B1.sda));
        mark(46, (`C0.state == 5 && `C0.be_done && `C0.be_err == 0 && !`C0.be_rbit && !`C0.hto) ||
                 (`C1.state == 5 && `C1.be_done && `C1.be_err == 0 && !`C1.be_rbit && !`C1.hto));
        mark(47, (`C0.state == 4 && `C0.be_done && `C0.be_err == 0 && `C0.wr && `C0.be_rbit && !`C0.sto) ||
                 (`C1.state == 4 && `C1.be_done && `C1.be_err == 0 && `C1.wr && `C1.be_rbit && !`C1.sto));
        mark(48, `C0.state == 0 && `C0.own && !`C0.go && `C0.hcnt >= `C0.tout);
        mark(49, `M0.busy && `M0.idle);
        mark(50, `C0.state == 1 && `C0.stuck && `C0.scl && !`C0.sda && `C0.auto_rec);
        mark(51, `C0.state == 6 && `C0.be_done && `C0.be_rbit && `C0.n < 8);
        mark(52, (tb_i2c_master_top.dut0.u_fscl.en && tb_i2c_master_top.dut0.u_fscl.cnt != 0 && tb_i2c_master_top.dut0.u_fscl.s == tb_i2c_master_top.dut0.u_fscl.dout) ||
                 (tb_i2c_master_top.dut0.u_fsda.en && tb_i2c_master_top.dut0.u_fsda.cnt != 0 && tb_i2c_master_top.dut0.u_fsda.s == tb_i2c_master_top.dut0.u_fsda.dout));
        mark(53, `R0.soft_rst && `R0.busy);
        mark(54, `R0.wen && `R0.a == 2 && `R0.pwdata[23:0] == 0);
        mark(55, `R0.presc < 4);
        mark(56, `R0.wen && `R0.a == 7 && ((`R0.pwdata[7:0] & {`R0.ev_rej, `R0.ev}) != 0));
        mark(59, tb_i2c_master_top.psel0 && tb_i2c_master_top.penable0 && `R0.a > 9);
        mark(60, `C0.state == 4 && `C0.be_valid && !`C0.wr && !`C0.nack);
        mark(61, `B0.state == 4 && `B0.tmo && !`B0.scl);
    end

    // irq edges of core 0
    always @(posedge tb_i2c_master_top.irq0) mark(57, 1'b1);
    always @(negedge tb_i2c_master_top.irq0) if ($time > 0) mark(58, 1'b1);

    final begin
        $display("---------------- functional coverage (RTL, both cores) ----------------");
        nhit = 0;
        for (k = 0; k < n_items; k = k + 1) begin
            if (hit[k] != 0) nhit = nhit + 1;
            $write("%-44s :", name[k]);
            if (hit[k] == 0) $write(" NOT HIT");
            for (t = 1; t <= NT; t = t + 1)
                if (hit[k][t]) $write(" TC-%02d", tc(t));
            $write("\n");
        end
        $display("items hit: %0d / %0d", nhit, n_items);
    end
endmodule
