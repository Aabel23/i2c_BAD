// Byte controller: runs one CPU command (one byte at most) on top of the bit engine.
// Command bits (FR-01..FR-03, FR-10): STA (START or repeated START), WR (send TXD,
// read ACK), RD (read a byte, then send ACK or NACK), STO (STOP at the end), RECOVER.
// The register block only passes legal commands (see i2c_apb_regs).
// End-of-command contract: a transfer command ends with exactly one of DONE,
// ARB_LOST, TIMEOUT, BUS_STUCK (NACK only comes with DONE); RECOVER ends with
// exactly one of REC_DONE, REC_FAIL, TIMEOUT. With AUTO_REC = 1 a BUS_STUCK is
// followed by a recovery in the same command. On every error the lines are
// released. Without STO the core keeps the bus (SCL held low) until the next command.
// Changes from the draft v0.1 (docs section 11.3):
//   - a WR that reads NACK sends a STOP by itself, then ends with DONE + NACK
//   - holding the bus with no CPU command for TIMEOUT cycles sends a STOP by
//     itself and raises TIMEOUT (BUSY = 1 during that STOP)
//   - each recovery pulse is a STOP attempt: SDA low while SCL is low, released
//     while SCL is high; it stops as soon as SDA rises, at most 9 pulses
module i2c_byte_ctrl #(
    parameter TW = 24              // width of TIMEOUT
) (
    input  wire          clk,
    input  wire          rst_n,
    input  wire          srst,        // EN = 0 or SOFT_RST: release the bus, go idle
    input  wire [TW-1:0] tout,        // pclk cycles, never 0 (see i2c_apb_regs)
    input  wire          go,          // 1-cycle pulse, legal command
    input  wire          c_sta,
    input  wire          c_sto,
    input  wire          c_wr,
    input  wire          c_rd,
    input  wire          c_nack,
    input  wire          c_rec,
    input  wire          auto_rec,    // CTRL.AUTO_REC (FR-15)
    input  wire [7:0]    txd,
    output reg  [7:0]    rxd,
    output wire          busy,
    output reg           own,         // this core holds the bus (after its START)
    output reg           rx_nack,     // last ACK bit read after WR: 1 = NACK
    // 1-cycle events for the FLAGS register
    output reg           ev_done,
    output reg           ev_nack,
    output reg           ev_arb,
    output reg           ev_tout,
    output reg           ev_stuck,
    output reg           ev_rdone,
    output reg           ev_rfail,
    // bit engine
    output reg  [1:0]    be_cmd,
    output reg           be_valid,
    output reg           be_wbit,
    output reg           be_chk,
    input  wire          be_done,
    input  wire          be_rbit,
    input  wire [1:0]    be_err,
    // bus monitor
    input  wire          bus_free,
    input  wire          stuck,
    input  wire          scl,
    input  wire          sda
);
    localparam B_START = 2'd0, B_RSTART = 2'd1, B_BIT = 2'd2, B_STOP = 2'd3;
    localparam BE_TOUT = 2'd1, BE_ARB = 2'd2;

    localparam S_IDLE  = 3'd0,
               S_FREE  = 3'd1,   // wait for a free bus before START
               S_START = 3'd2,   // START or repeated START
               S_BITS  = 3'd3,   // 8 data bits
               S_ACK   = 3'd4,   // ACK bit (read after WR, sent after RD)
               S_STOP  = 3'd5,
               S_REC   = 3'd6;   // recovery: one STOP attempt per pulse, at most 9

    reg [2:0]    state;
    reg          sto, wr, nack;
    reg          hto;            // the running STOP comes from the hold timeout
    reg [7:0]    sh;
    reg [3:0]    n;              // bits sent or read, recovery pulses
    reg          pend;           // a bit engine command is running
    reg [TW-1:0] hcnt;           // cycles the core has held the bus with no command

    assign busy = (state != S_IDLE);

    task issue(input [1:0] c, input w, input k);
        begin
            be_cmd   <= c;
            be_wbit  <= w;
            be_chk   <= k;
            be_valid <= 1'b1;
            pend     <= 1'b1;
        end
    endtask

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_IDLE;
            {sto, wr, nack, hto} <= 4'b0;
            sh <= 8'd0; n <= 4'd0; pend <= 1'b0; hcnt <= {TW{1'b0}};
            rxd <= 8'd0; own <= 1'b0; rx_nack <= 1'b0;
            {ev_done, ev_nack, ev_arb, ev_tout, ev_stuck, ev_rdone, ev_rfail} <= 7'b0;
            be_cmd <= B_START; be_valid <= 1'b0; be_wbit <= 1'b1; be_chk <= 1'b0;
        end else if (srst) begin
            state <= S_IDLE; pend <= 1'b0; own <= 1'b0; be_valid <= 1'b0; hto <= 1'b0;
            hcnt  <= {TW{1'b0}};
            {ev_done, ev_nack, ev_arb, ev_tout, ev_stuck, ev_rdone, ev_rfail} <= 7'b0;
        end else begin
            be_valid <= 1'b0;
            {ev_done, ev_nack, ev_arb, ev_tout, ev_stuck, ev_rdone, ev_rfail} <= 7'b0;
            if (be_done) pend <= 1'b0;

            // time the bus has been held waiting for the CPU
            if (state == S_IDLE && own && !go) begin
                if (hcnt != {TW{1'b1}}) hcnt <= hcnt + 1'b1;
            end else
                hcnt <= {TW{1'b0}};

            // bit engine error: lines are already released, the command ends here
            if (be_done && be_err != 2'd0) begin
                ev_arb  <= (be_err == BE_ARB);
                ev_tout <= (be_err == BE_TOUT);
                own     <= 1'b0;
                state   <= S_IDLE;
            end else case (state)
            S_IDLE:
                if (go) begin
                    {sto, wr, nack} <= {c_sto, c_wr, c_nack};
                    hto <= 1'b0;
                    sh  <= txd;
                    n   <= 4'd0;
                    if (c_rec) begin
                        own   <= 1'b0;
                        state <= S_REC;
                    end else if (c_sta && !own) state <= S_FREE;
                    else if (c_sta)             state <= S_START;
                    else if (c_wr || c_rd)      state <= S_BITS;
                    else                        state <= S_STOP;
                end else if (own && hcnt >= tout) begin
                    hto   <= 1'b1;               // CPU gone quiet mid-transfer:
                    wr    <= 1'b0;               // let the bus go with a STOP
                    state <= S_STOP;
                end

            S_FREE:
                if (bus_free) state <= S_START;
                else if (stuck) begin
                    if (scl && !sda) begin           // SDA held low while SCL is high
                        ev_stuck <= 1'b1;
                        state    <= auto_rec ? S_REC : S_IDLE;
                    end else begin                   // SCL held low, or bus busy too long
                        ev_tout <= 1'b1;
                        state   <= S_IDLE;
                    end
                end

            S_START:
                if (!pend && !be_valid) issue(own ? B_RSTART : B_START, 1'b1, 1'b0);
                else if (be_done) begin
                    own   <= 1'b1;
                    state <= S_BITS;                 // STA always comes with WR
                end

            S_BITS:
                if (!pend && !be_valid) issue(B_BIT, wr ? sh[7] : 1'b1, wr);
                else if (be_done) begin
                    sh <= {sh[6:0], be_rbit};
                    n  <= n + 4'd1;
                    if (n == 4'd7) state <= S_ACK;
                end

            S_ACK:
                if (!pend && !be_valid) issue(B_BIT, wr ? 1'b1 : nack, 1'b0);
                else if (be_done) begin
                    if (wr) rx_nack <= be_rbit;
                    else    rxd     <= sh;
                    if (sto || (wr && be_rbit))      // NACK after WR: STOP by itself
                        state <= S_STOP;
                    else begin
                        ev_done <= 1'b1;
                        state   <= S_IDLE;
                    end
                end

            S_STOP:
                if (!pend && !be_valid) issue(B_STOP, 1'b0, 1'b0);
                else if (be_done) begin
                    own     <= 1'b0;
                    ev_tout <= hto;
                    ev_done <= !hto && be_rbit;      // SDA did not rise: someone else
                    ev_arb  <= !hto && !be_rbit;     // holds it low (FR-11)
                    ev_nack <= wr && rx_nack && be_rbit;
                    state   <= S_IDLE;
                end

            S_REC:                                   // STOP attempt: done once SDA rises
                if (!pend && !be_valid) issue(B_STOP, 1'b0, 1'b0);
                else if (be_done) begin
                    n <= n + 4'd1;
                    if (be_rbit) begin
                        ev_rdone <= 1'b1;
                        state    <= S_IDLE;
                    end else if (n == 4'd8) begin
                        ev_rfail <= 1'b1;
                        state    <= S_IDLE;
                    end
                end

            default: state <= S_IDLE;
            endcase
        end
    end
endmodule
