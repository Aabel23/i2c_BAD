// Bit engine: executes one bus primitive per command on open-drain SCL/SDA.
// One timing value DIV (pclk cycles): tLOW = tHIGH = DIV, data hold = DIV/2.
//   START  : SDA low with SCL high, wait DIV (tHD;STA), SCL low
//   RSTART : release SDA, release SCL, wait DIV (tSU;STA), SDA low ...
//   BIT    : drive/release SDA, clock one bit, sample SDA while SCL is high
//   STOP   : SCL low, SDA low, release SCL, wait DIV (tSU;STO), release SDA,
//            wait DIV (tBUF), sample SDA. Also the recovery pulse.
// START, RSTART and BIT end with SCL held low and the data hold elapsed, so the
// next primitive may change SDA at once. The high time is counted only once SCL
// is seen high (clock stretching); each wait for SCL high is bounded by TOUT and
// on timeout both lines are released.
// Multi-master: a high phase ends early when another master pulls SCL low
// (clock synchronization), and a released 1 that reads 0 while SCL is high
// means another master won the arbitration: release everything and report.
module i2c_bit_engine (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        srst,       // CTRL.EN = 0: release the bus, go idle (G-11)
    input  wire [15:0] div,        // pclk cycles per SCL half period
    input  wire [23:0] tout,       // us
    input  wire        tick,       // 1 us
    input  wire [1:0]  cmd,
    input  wire        cmd_valid,  // only sampled while idle
    input  wire        wbit,       // BIT: 0 = pull SDA low, 1 = release
    input  wire        chk,        // BIT: report E_ARB if a released 1 reads 0
    output reg         done,       // 1-cycle pulse
    output reg         rbit,       // BIT: SDA while SCL high; STOP: SDA tBUF after release
    output reg  [1:0]  err,        // valid with done
    input  wire        scl,        // filtered levels
    input  wire        sda,
    output reg         scl_oe,     // 1 = pull low
    output reg         sda_oe
);
    localparam C_START = 2'd0, C_RSTART = 2'd1, C_BIT = 2'd2, C_STOP = 2'd3;
    localparam E_NONE = 2'd0, E_TOUT = 2'd1, E_ARB = 2'd2;

    localparam S_IDLE   = 4'd0,
               S_HDSTA  = 4'd1,   // SDA low, SCL high: wait THIGH
               S_HDDAT  = 4'd2,   // SCL low: wait THD_DAT, then done
               S_LOW    = 4'd3,   // SDA set: wait rest of TLOW, then release SCL
               S_WAITHI = 4'd4,   // wait SCL seen high, at most TOUT
               S_HIGH   = 4'd5,   // BIT: wait THIGH, sample SDA
               S_SUSTA  = 4'd6,   // RSTART: wait TLOW, check SDA, then SDA low
               S_PRESTO = 4'd7,   // STOP: SCL low, wait THD_DAT, then SDA low
               S_SUSTO  = 4'd8,   // STOP: wait THIGH, release SDA
               S_BUF    = 4'd9;   // STOP: wait TLOW, sample SDA

    reg [3:0]  state, ret;
    reg [15:0] cnt;
    reg [23:0] ucnt;
    reg        wb, ck;

    wire [15:0] tlow   = div;
    wire [15:0] thigh  = div;
    wire [15:0] thd    = {1'b0, div[15:1]};
    wire [15:0] tlow_d = (tlow > thd) ? (tlow - thd) : 16'd1;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state  <= S_IDLE;
            ret    <= S_IDLE;
            cnt    <= 16'd0;
            ucnt   <= 24'd0;
            wb     <= 1'b1;
            ck     <= 1'b0;
            done   <= 1'b0;
            rbit   <= 1'b1;
            err    <= E_NONE;
            scl_oe <= 1'b0;
            sda_oe <= 1'b0;
        end else if (srst) begin
            state  <= S_IDLE;
            done   <= 1'b0;
            err    <= E_NONE;
            scl_oe <= 1'b0;
            sda_oe <= 1'b0;
        end else begin
            done <= 1'b0;
            case (state)
            S_IDLE: if (cmd_valid) begin
                cnt  <= 16'd0;
                ucnt <= 24'd0;
                err  <= E_NONE;
                wb   <= wbit;
                ck   <= chk;
                case (cmd)
                C_START:  begin sda_oe <= 1'b1;                  state <= S_HDSTA;  end
                C_RSTART: begin sda_oe <= 1'b0; ret <= S_SUSTA;  state <= S_LOW;    end
                C_BIT:    begin sda_oe <= ~wbit; ret <= S_HIGH;  state <= S_LOW;    end
                C_STOP:   begin scl_oe <= 1'b1;                  state <= S_PRESTO; end
                endcase
            end

            S_HDSTA:
                if (cnt >= thigh) begin
                    scl_oe <= 1'b1;
                    cnt    <= 16'd0;
                    state  <= S_HDDAT;
                end else cnt <= cnt + 16'd1;

            S_HDDAT:
                if (cnt >= thd) begin
                    done  <= 1'b1;
                    state <= S_IDLE;
                end else cnt <= cnt + 16'd1;

            S_LOW:
                if (cnt >= tlow_d) begin
                    scl_oe <= 1'b0;
                    ucnt   <= 24'd0;
                    state  <= S_WAITHI;
                end else cnt <= cnt + 16'd1;

            S_WAITHI:
                if (scl) begin
                    cnt   <= 16'd0;
                    state <= ret;
                end else if (ucnt >= tout) begin
                    scl_oe <= 1'b0;
                    sda_oe <= 1'b0;
                    err    <= E_TOUT;
                    done   <= 1'b1;
                    state  <= S_IDLE;
                end else if (tick)
                    ucnt <= ucnt + 24'd1;

            S_HIGH:
                if (!scl || cnt >= thigh) begin   // own high time over, or another master
                    scl_oe <= 1'b1;               // pulled SCL low (clock synchronization)
                    cnt    <= 16'd0;
                    state  <= S_HDDAT;
                end else if (ck && wb && !sda) begin
                    err   <= E_ARB;               // lost arbitration: both lines are
                    done  <= 1'b1;                // already released, stop here
                    state <= S_IDLE;
                end else begin
                    rbit <= sda;
                    cnt  <= cnt + 16'd1;
                end

            S_SUSTA:
                if (cnt >= tlow) begin
                    cnt <= 16'd0;
                    if (!sda) begin            // released SDA reads 0: another master
                        err   <= E_ARB;
                        done  <= 1'b1;
                        state <= S_IDLE;
                    end else begin
                        sda_oe <= 1'b1;
                        state  <= S_HDSTA;
                    end
                end else cnt <= cnt + 16'd1;

            S_PRESTO:
                if (cnt >= thd) begin
                    sda_oe <= 1'b1;
                    cnt    <= 16'd0;
                    ret    <= S_SUSTO;
                    state  <= S_LOW;
                end else cnt <= cnt + 16'd1;

            S_SUSTO:
                if (cnt >= thigh) begin
                    sda_oe <= 1'b0;
                    cnt    <= 16'd0;
                    state  <= S_BUF;
                end else cnt <= cnt + 16'd1;

            S_BUF:
                if (cnt >= tlow) begin
                    rbit  <= sda;
                    done  <= 1'b1;
                    state <= S_IDLE;
                end else cnt <= cnt + 16'd1;

            default: state <= S_IDLE;
            endcase
        end
    end
endmodule
