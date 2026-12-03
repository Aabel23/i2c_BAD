// Bus monitor and the 1 us tick shared by every timeout.
// busy:     set by a START (SDA falls while SCL is high), cleared by a STOP
//           (SDA rises while SCL is high), whoever sends them. Also cleared when
//           both lines stay high for 50 us (SMBus bus-idle rule), so a transfer
//           aborted without STOP does not leave the bus busy for ever.
// bus_free: not busy and SCL = SDA = 1 for at least DIV cycles (>= tBUF).
// stuck:    bus not free for at least TOUT us while the core pulls neither line.
//           The counter restarts whenever the bus is free or the core drives,
//           so it measures how long somebody else has held the bus.
module i2c_bus_mon #(
    parameter CLK_PER_US = 50      // pclk cycles per us
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] div,        // pclk cycles
    input  wire [23:0] tout,       // us
    input  wire        scl,        // filtered levels
    input  wire        sda,
    input  wire        drive,      // scl_oe | sda_oe
    output reg         tick,       // 1-cycle pulse every us
    output reg         busy,
    output wire        bus_free,
    output wire        stuck
);
    reg [7:0]  pcnt;
    reg [15:0] bf_cnt;
    reg [23:0] nf_cnt;
    reg [5:0]  idle_us;
    reg        sda_d;

    assign bus_free = !busy && (bf_cnt >= div);
    assign stuck    = (nf_cnt >= tout);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pcnt    <= 8'd0;
            tick    <= 1'b0;
            busy    <= 1'b0;
            idle_us <= 6'd0;
            sda_d   <= 1'b1;
            bf_cnt  <= 16'd0;
            nf_cnt  <= 24'd0;
        end else begin
            tick <= 1'b0;
            if (pcnt == CLK_PER_US - 1) begin
                pcnt <= 8'd0;
                tick <= 1'b1;
            end else
                pcnt <= pcnt + 8'd1;

            // START / STOP seen on the bus, or 50 us of idle lines
            sda_d <= sda;
            if (!(scl && sda))
                idle_us <= 6'd0;
            else if (tick && idle_us != 6'd50)
                idle_us <= idle_us + 6'd1;
            if (scl && sda_d && !sda)                            busy <= 1'b1;
            else if ((scl && !sda_d && sda) || idle_us == 6'd50) busy <= 1'b0;

            // time both lines have been high
            if (!(scl && sda))
                bf_cnt <= 16'd0;
            else if (bf_cnt < div)
                bf_cnt <= bf_cnt + 16'd1;

            // time the bus has been held by somebody else
            if (bus_free || drive)
                nf_cnt <= 24'd0;
            else if (tick && !stuck)
                nf_cnt <= nf_cnt + 24'd1;
        end
    end
endmodule
