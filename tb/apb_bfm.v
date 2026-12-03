// APB3 master BFM with the register map of the minimal core.
// run(): clear FLAGS, optional TXDATA write, CMD write, poll STATUS until BUSY = 0,
// read FLAGS. Every command is checked against the end-of-command contract (TC-18):
//   rejected command : FLAGS = CMD_REJ only
//   RECOVER          : exactly one of REC_DONE, REC_FAIL, TIMEOUT
//   transfer         : exactly one of DONE, ARB_LOST, TIMEOUT, BUS_STUCK; NACK only with DONE;
//                      with AUTO_REC, BUS_STUCK plus exactly one of REC_DONE, REC_FAIL, TIMEOUT
// A command that never ends within 500 ms of simulated time counts as a hang.
`timescale 1ns/1ps
module apb_bfm (
    input  wire        pclk,
    output reg         psel    = 1'b0,
    output reg         penable = 1'b0,
    output reg         pwrite  = 1'b0,
    output reg  [7:0]  paddr   = 8'd0,
    output reg  [31:0] pwdata  = 32'd0,
    input  wire [31:0] prdata
);
    localparam CTRL = 8'h00, PRESC = 8'h04, TOUT = 8'h08, TXD = 8'h0C, RXD = 8'h10,
               CMD = 8'h14, STAT = 8'h18, FLAGS = 8'h1C, INTEN = 8'h20, VER = 8'h24;
    integer hangs = 0, broken = 0, ncmd = 0;
    reg     auto_on = 1'b0;

    task wr(input [7:0] a, input [31:0] d);
        begin
            @(posedge pclk);
            psel <= 1'b1; penable <= 1'b0; pwrite <= 1'b1; paddr <= a; pwdata <= d;
            @(posedge pclk);
            penable <= 1'b1;
            @(posedge pclk);
            psel <= 1'b0; penable <= 1'b0; pwrite <= 1'b0;
        end
    endtask

    task rd(input [7:0] a, output [31:0] d);
        begin
            @(posedge pclk);
            psel <= 1'b1; penable <= 1'b0; pwrite <= 1'b0; paddr <= a;
            @(posedge pclk);
            penable <= 1'b1;
            @(negedge pclk);
            d = prdata;
            @(posedge pclk);
            psel <= 1'b0; penable <= 1'b0;
        end
    endtask

    task contract(input [5:0] c, input [7:0] f);
        reg ok;
        begin
            ncmd = ncmd + 1;
            if (f[7])
                ok = (f == 8'h80);
            else if (c[5])
                ok = (f[0] + f[1] + f[2] + f[4] == 0) && (f[3] + f[5] + f[6] == 1);
            else if (f[4] && (f[3] || f[5] || f[6]))
                ok = auto_on && (f[0] + f[1] + f[2] == 0) && (f[3] + f[5] + f[6] == 1);
            else
                ok = (f[5] + f[6] == 0) && (f[0] + f[2] + f[3] + f[4] == 1) && (!f[1] || f[0]);
            if (!ok) begin
                broken = broken + 1;
                $display("  [CONTRACT] %m: command %h ended with FLAGS %b", c, f);
            end
        end
    endtask

    task run(input [5:0] c, input [7:0] txd, output [7:0] fl, output [31:0] st);
        realtime t0;
        reg [31:0] f;
        begin
            wr(FLAGS, 32'hFF);
            if (c[2]) wr(TXD, {24'd0, txd});
            wr(CMD, {26'd0, c});
            t0 = $realtime;
            rd(STAT, st);
            while (st[0] && $realtime - t0 < 500e6) begin
                #1000;
                rd(STAT, st);
            end
            if (st[0]) begin
                hangs = hangs + 1;
                $display("  [HANG] %m: command %h never ended", c);
            end
            rd(FLAGS, f);
            fl = f[7:0];
            contract(c, fl);
        end
    endtask

    // CTRL = EN | FLT_EN | AUTO_REC as given
    task setup(input [15:0] presc, input [23:0] tout_cyc, input flt, input auto);
        begin
            wr(CTRL, 32'd0);
            wr(PRESC, {16'd0, presc});
            wr(TOUT, {8'd0, tout_cyc});
            wr(CTRL, {28'd0, auto, 1'b0, flt, 1'b1});
            auto_on = auto;
        end
    endtask
endmodule
