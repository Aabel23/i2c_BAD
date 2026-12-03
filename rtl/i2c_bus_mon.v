// Bus monitor (FR-09, FR-11).
// busy:     set by a START (SDA falls while SCL is high), cleared by a STOP
//           (SDA rises while SCL is high), whoever sends them. Also cleared when
//           both lines stay high for IDLE_CYC cycles (SMBus bus-idle rule, 50 us at
//           50 MHz), so a transfer aborted without STOP does not leave it set.
// bus_free: not busy and SCL = SDA = 1 for at least 2 x DIV cycles: one SCL
//           period (4 ticks) of bus-free time before the next START.
// stuck:    bus not free for at least TIMEOUT cycles while the core pulls
//           neither line. The counter restarts whenever
//           the bus is free or the core drives, so it measures how long somebody
//           else has held the bus.
module i2c_bus_mon #(
    parameter DW       = 18,
    parameter TW       = 24,
    parameter IDLE_CYC = 2500
) (
    input  wire          clk,
    input  wire          rst_n,
    input  wire [DW-1:0] div,        // pclk cycles
    input  wire [TW-1:0] tout,       // pclk cycles, never 0 (see i2c_apb_regs)
    input  wire          scl,        // filtered levels
    input  wire          sda,
    input  wire          drive,      // scl_oe | sda_oe
    output reg           busy,
    output wire          bus_free,
    output wire          stuck
);
    reg [DW:0]   bf_cnt;
    reg [TW-1:0] nf_cnt;
    reg [11:0]   idle_cnt;
    reg          sda_d;

    wire [DW:0] tbuf = {div, 1'b0};
    wire        idle = (idle_cnt == IDLE_CYC[11:0]);

    assign bus_free = !busy && (bf_cnt >= tbuf);
    assign stuck    = (nf_cnt >= tout);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            busy     <= 1'b0;
            idle_cnt <= 12'd0;
            sda_d    <= 1'b1;
            bf_cnt   <= {(DW+1){1'b0}};
            nf_cnt   <= {TW{1'b0}};
        end else begin
            // START / STOP seen on the bus, or idle lines for IDLE_CYC cycles
            sda_d <= sda;
            if (!(scl && sda))
                idle_cnt <= 12'd0;
            else if (!idle)
                idle_cnt <= idle_cnt + 12'd1;
            if (scl && sda_d && !sda)            busy <= 1'b1;
            else if ((scl && !sda_d && sda) || idle) busy <= 1'b0;

            // time both lines have been high
            if (!(scl && sda))
                bf_cnt <= {(DW+1){1'b0}};
            else if (bf_cnt < tbuf)
                bf_cnt <= bf_cnt + 1'b1;

            // time the bus has been held by somebody else
            if (bus_free || drive)
                nf_cnt <= {TW{1'b0}};
            else if (nf_cnt != {TW{1'b1}})
                nf_cnt <= nf_cnt + 1'b1;
        end
    end
endmodule
