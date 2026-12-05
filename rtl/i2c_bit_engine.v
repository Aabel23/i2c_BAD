// Bit engine: executes one bus primitive per command on open-drain SCL/SDA.
// One SCL period is 4 ticks (tick = PRESCALE + 1 pclk cycles); DIV = 2 ticks:
// tLOW = tHIGH = DIV, data changes DIV/2 (1 tick) after SCL falls.
//   START  : SDA low with SCL high, wait DIV (tHD;STA), SCL low
//   RSTART : release SDA, release SCL, wait DIV (tSU;STA), SDA low ...
//   BIT    : drive/release SDA, clock one bit, sample SDA while SCL is high
//   STOP   : SCL low, SDA low, release SCL, wait DIV (tSU;STO), release SDA,
//            wait DIV (tBUF). The STOP counts as sent if SDA is seen high at any
//            time in tBUF, so neither a slow rise nor another master's START
//            right after it matters. Bus recovery repeats this primitive: each
//            pulse is a STOP attempt.
// START, RSTART and BIT end with SCL held low and the data hold elapsed, so the
// next primitive may change SDA at once. The high time is counted only once SCL
// is seen high (clock stretching); each wait for SCL high is bounded by TIMEOUT
// and on timeout both lines are released.
// Multi-master: a high phase ends early when another master pulls SCL low
// (clock synchronization), and a released 1 that reads 0 while SCL is high
// means another master won the arbitration: release everything and report.
module i2c_bit_engine #(
    parameter DW = 18,             // width of DIV
    parameter TW = 24              // width of TIMEOUT
) (
    input  wire          clk,
    input  wire          rst_n,
    input  wire          srst,       // EN = 0 or SOFT_RST: release the bus, go idle
    input  wire [DW-1:0] div,        // pclk cycles per SCL half period
    input  wire [TW-1:0] tout,       // pclk cycles, never 0 (see i2c_apb_regs)
    input  wire [1:0]    cmd,
    input  wire          cmd_valid,  // only sampled while idle
    input  wire          wbit,       // BIT: 0 = pull SDA low, 1 = release
    input  wire          chk,        // BIT: report E_ARB if a released 1 reads 0
    output reg           done,       // 1-cycle pulse
    output reg           rbit,       // BIT: SDA while SCL high; STOP: SDA rose during tBUF
    output reg  [1:0]    err,        // valid with done
    input  wire          scl,        // filtered levels
    input  wire          sda,
    output reg           scl_oe,     // 1 = pull low
    output reg           sda_oe
);
    localparam C_START = 2'd0, C_RSTART = 2'd1, C_BIT = 2'd2, C_STOP = 2'd3;
    localparam E_NONE = 2'd0, E_TOUT = 2'd1, E_ARB = 2'd2;

    localparam S_IDLE   = 4'd0,
               S_HDSTA  = 4'd1,   // SDA low, SCL high: wait DIV
               S_HDDAT  = 4'd2,   // SCL low: wait DIV/2, then done
               S_LOW    = 4'd3,   // SDA set: wait rest of DIV, then release SCL
               S_WAITHI = 4'd4,   // wait SCL seen high, at most TIMEOUT
               S_HIGH   = 4'd5,   // BIT: wait DIV, sample SDA
               S_SUSTA  = 4'd6,   // RSTART: wait DIV, check SDA, then SDA low
               S_PRESTO = 4'd7,   // STOP: SCL low, wait DIV/2, then SDA low
               S_SUSTO  = 4'd8,   // STOP: wait DIV, release SDA
               S_BUF    = 4'd9;   // STOP: wait DIV, sample SDA

    reg [3:0]    state, ret;
    reg [DW-1:0] cnt;
    reg [TW-1:0] ucnt;
    reg          wb, ck;

    wire [DW-1:0] thd    = div >> 1;
    wire [DW-1:0] tlow_d = (div > thd) ? (div - thd) : {{(DW-1){1'b0}}, 1'b1};
    wire          tmo    = (ucnt >= tout);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state  <= S_IDLE;
            ret    <= S_IDLE;
            cnt    <= {DW{1'b0}};
            ucnt   <= {TW{1'b0}};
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
                cnt  <= {DW{1'b0}};
                ucnt <= {TW{1'b0}};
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
                if (cnt >= div) begin
                    scl_oe <= 1'b1;
                    cnt    <= {DW{1'b0}};
                    state  <= S_HDDAT;
                end else cnt <= cnt + 1'b1;

            S_HDDAT:
                if (cnt >= thd) begin
                    done  <= 1'b1;
                    state <= S_IDLE;
                end else cnt <= cnt + 1'b1;

            S_LOW:
                if (cnt >= tlow_d) begin
                    scl_oe <= 1'b0;
                    ucnt   <= {TW{1'b0}};
                    state  <= S_WAITHI;
                end else cnt <= cnt + 1'b1;

            S_WAITHI:
                if (scl) begin
                    cnt   <= {DW{1'b0}};
                    state <= ret;
                end else if (tmo) begin
                    scl_oe <= 1'b0;
                    sda_oe <= 1'b0;
                    err    <= E_TOUT;
                    done   <= 1'b1;
                    state  <= S_IDLE;
                end else if (ucnt != {TW{1'b1}})
                    ucnt <= ucnt + 1'b1;

            S_HIGH:
                if (!scl || cnt >= div) begin     // own high time over, or another master
                    scl_oe <= 1'b1;               // pulled SCL low (clock synchronization)
                    cnt    <= {DW{1'b0}};
                    state  <= S_HDDAT;
                end else if (ck && wb && !sda) begin
                    err   <= E_ARB;               // lost arbitration: both lines are
                    done  <= 1'b1;                // already released, stop here
                    state <= S_IDLE;
                end else begin
                    rbit <= sda;
                    cnt  <= cnt + 1'b1;
                end

            S_SUSTA:
                if (cnt >= div) begin
                    cnt <= {DW{1'b0}};
                    if (!sda) begin            // released SDA reads 0: another master
                        err   <= E_ARB;
                        done  <= 1'b1;
                        state <= S_IDLE;
                    end else begin
                        sda_oe <= 1'b1;
                        state  <= S_HDSTA;
                    end
                end else cnt <= cnt + 1'b1;

            S_PRESTO:
                if (cnt >= thd) begin
                    sda_oe <= 1'b1;
                    cnt    <= {DW{1'b0}};
                    ret    <= S_SUSTO;
                    state  <= S_LOW;
                end else cnt <= cnt + 1'b1;

            S_SUSTO:
                if (cnt >= div) begin
                    sda_oe <= 1'b0;
                    rbit   <= 1'b0;
                    cnt    <= {DW{1'b0}};
                    state  <= S_BUF;
                end else cnt <= cnt + 1'b1;

            S_BUF:                             // SDA seen high at any time: the STOP
                if (cnt >= div) begin          // happened, whatever the rise time
                    done  <= 1'b1;
                    state <= S_IDLE;
                end else begin
                    if (sda) rbit <= 1'b1;
                    cnt <= cnt + 1'b1;
                end

            default: state <= S_IDLE;
            endcase
        end
    end
endmodule
