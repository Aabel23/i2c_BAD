// APB3 master BFM with the register map of the minimal core.
// run(): optional DATA write, CMD write, then poll STATUS until BUSY = 0.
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
    localparam CTRL = 8'h00, DIV = 8'h04, TOUT = 8'h08, DATA = 8'h0C, CMD = 8'h10;
    integer hangs = 0;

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

    task run(input [5:0] c, input [7:0] txd, output [31:0] st);
        realtime t0;
        begin
            if (c[2]) wr(DATA, {24'd0, txd});
            wr(CMD, {26'd0, c});
            t0 = $realtime;
            rd(CMD, st);
            while (st[0] && $realtime - t0 < 500e6) begin
                #1000;
                rd(CMD, st);
            end
            if (st[0]) begin
                hangs = hangs + 1;
                $display("  [HANG] %m: command %h never ended", c);
            end
        end
    endtask

    task setup(input [15:0] div, input [23:0] tout_us);
        begin
            wr(CTRL, 32'd0);
            wr(DIV, {16'd0, div});
            wr(TOUT, {8'd0, tout_us});
            wr(CTRL, 32'd1);
        end
    endtask
endmodule
