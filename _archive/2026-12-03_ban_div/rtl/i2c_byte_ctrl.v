// Byte controller: runs one CPU command (one byte at most) on top of the bit engine.
// Command bits: STA (START or repeated START), WR (send TXD, read ACK),
// RD (read a byte, then send ACK or NACK), STO (STOP at the end), RECOVER.
// The register block only passes legal commands (see i2c_apb_regs).
// Every wait is bounded: the bit engine times out on SCL, and the wait for a
// free bus ends with STUCK after TOUT. Without STO the core keeps the bus
// (SCL held low) until the next command.
module i2c_byte_ctrl (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       srst,        // CTRL.EN = 0: release the bus, go idle
    input  wire       go,          // 1-cycle pulse, legal command
    input  wire       c_sta,
    input  wire       c_sto,
    input  wire       c_wr,
    input  wire       c_rd,
    input  wire       c_nack,
    input  wire       c_rec,
    input  wire [7:0] txd,
    output reg  [7:0] rxd,
    output wire       busy,
    output reg        own,         // this core holds the bus (after its START)
    output reg        rx_nack,     // ACK bit read after WR: 1 = NACK
    output reg        arb_lost,
    output reg        timeout,
    output reg        bus_stuck,
    output reg        rec_fail,
    // bit engine
    output reg  [1:0] be_cmd,
    output reg        be_valid,
    output reg        be_wbit,
    output reg        be_chk,
    input  wire       be_done,
    input  wire       be_rbit,
    input  wire [1:0] be_err,
    // bus monitor
    input  wire       bus_free,
    input  wire       stuck,
    input  wire       scl
);
    localparam B_START = 2'd0, B_RSTART = 2'd1, B_BIT = 2'd2, B_STOP = 2'd3;
    localparam BE_TOUT = 2'd1, BE_ARB = 2'd2;

    localparam S_IDLE  = 3'd0,
               S_FREE  = 3'd1,   // wait for a free bus before START
               S_START = 3'd2,   // START or repeated START
               S_BITS  = 3'd3,   // 8 data bits
               S_ACK   = 3'd4,   // ACK bit (read after WR, sent after RD)
               S_STOP  = 3'd5,
               S_RPUL  = 3'd6,   // recovery: one STOP pulse, at most 9
               S_RFREE = 3'd7;   // recovery: wait for a free bus

    reg [2:0] state;
    reg       sto, wr, nack;
    reg [7:0] sh;
    reg [3:0] n;                 // bits sent or read, recovery pulses
    reg       pend;              // a bit engine command is running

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
            {sto, wr, nack} <= 3'b0;
            sh <= 8'd0; n <= 4'd0; pend <= 1'b0;
            rxd <= 8'd0; own <= 1'b0; rx_nack <= 1'b0;
            {arb_lost, timeout, bus_stuck, rec_fail} <= 4'b0;
            be_cmd <= B_START; be_valid <= 1'b0; be_wbit <= 1'b1; be_chk <= 1'b0;
        end else if (srst) begin
            state <= S_IDLE; pend <= 1'b0; own <= 1'b0; be_valid <= 1'b0;
        end else begin
            be_valid <= 1'b0;
            if (be_done) pend <= 1'b0;

            // bit engine error: lines are already released, the command ends here
            if (be_done && be_err != 2'd0) begin
                arb_lost <= (be_err == BE_ARB);
                timeout  <= (be_err == BE_TOUT);
                own      <= 1'b0;
                state    <= S_IDLE;
            end else case (state)
            S_IDLE: if (go) begin
                {sto, wr, nack} <= {c_sto, c_wr, c_nack};
                {rx_nack, arb_lost, timeout, bus_stuck, rec_fail} <= 5'b0;
                sh <= txd;
                n  <= 4'd0;
                if (c_rec) begin
                    own      <= 1'b0;
                    state    <= S_RPUL;
                end else if (c_sta && !own) state <= S_FREE;
                else if (c_sta)             state <= S_START;
                else if (c_wr || c_rd)      state <= S_BITS;
                else                        state <= S_STOP;
            end

            S_FREE:
                if (bus_free) state <= S_START;
                else if (stuck) begin            // SCL low: held clock; else SDA held low
                    timeout   <= !scl;
                    bus_stuck <= scl;
                    state     <= S_IDLE;
                end

            S_START:
                if (!pend && !be_valid) issue(own ? B_RSTART : B_START, 1'b1, 1'b0);
                else if (be_done) begin
                    own   <= 1'b1;
                    state <= S_BITS;            // STA always comes with WR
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
                    state <= sto ? S_STOP : S_IDLE;
                end

            S_STOP:
                if (!pend && !be_valid) issue(B_STOP, 1'b1, 1'b0);
                else if (be_done) begin
                    own   <= 1'b0;
                    state <= S_IDLE;
                end

            S_RPUL:                              // pulse while SDA is held low
                if (!pend && !be_valid) issue(B_STOP, 1'b1, 1'b0);
                else if (be_done) begin
                    n <= n + 4'd1;
                    if (be_rbit)         state <= S_RFREE;
                    else if (n == 4'd8) begin
                        rec_fail <= 1'b1;
                        state    <= S_IDLE;
                    end
                end

            S_RFREE:                             // success only on a really free bus
                if (bus_free) state <= S_IDLE;
                else if (stuck) begin
                    rec_fail <= 1'b1;
                    state    <= S_IDLE;
                end

            default: state <= S_IDLE;
            endcase
        end
    end
endmodule
