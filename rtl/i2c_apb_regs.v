// APB3 register block (FR-12, FR-13, FR-16): 32-bit registers, no wait states,
// PSLVERR always 0. Unmapped addresses read 0, writes to them are ignored.
//   0x00 CTRL      RW   [0] EN  [1] FLT_EN  [2] SOFT_RST (self-clearing)  [3] AUTO_REC
//   0x04 PRESCALE  RW   [15:0] tick = PRESCALE + 1 pclk cycles, values below
//                       MIN_PRESCALE act as MIN_PRESCALE (reset 0x7C: 100 kHz at 50 MHz)
//   0x08 TIMEOUT   RW   [23:0] pclk cycles (reset 1 000 000 = 20 ms, or all ones when
//                       TW < 20). Writing 0 is ignored, so every wait stays bounded
//                       (change from draft v0.1)
//   0x0C TXDATA    RW   [7:0] byte to send
//   0x10 RXDATA    RO   [7:0] last byte read
//   0x14 CMD       WO   [0] STA [1] STO [2] WR [3] RD [4] NACK [5] RECOVER
//   0x18 STATUS    RO   [0] BUSY [1] BUS_BUSY [2] RX_NACK [3] SCL_LVL [4] SDA_LVL
//   0x1C FLAGS     W1C  [0] DONE [1] NACK [2] ARB_LOST [3] TIMEOUT [4] BUS_STUCK
//                       [5] REC_DONE [6] REC_FAIL [7] CMD_REJ
//   0x20 INT_EN    RW   same layout as FLAGS; irq = |(FLAGS & INT_EN)
//   0x24 VERSION   RO   0x0000_0002 (draft v0.1 plus the changes in docs section 12)
// A CMD write starts a command only when EN = 1, BUSY = 0 and the pattern is
// legal: STA+WR[+STO], RECOVER, or (core already holds the bus) WR, WR+STO, RD,
// RD+NACK, RD+NACK+STO, STO. Anything else is ignored and sets CMD_REJ.
module i2c_apb_regs #(
    parameter PW           = 16,   // PRESCALE_W
    parameter TW           = 24,   // TIMEOUT_W
    parameter MIN_PRESCALE = 4
) (
    input  wire          clk,
    input  wire          rst_n,
    input  wire          psel,
    input  wire          penable,
    input  wire          pwrite,
    /* verilator lint_off UNUSEDSIGNAL */
    input  wire [7:0]    paddr,      // byte address, word aligned: only [5:2] decoded
    input  wire [31:0]   pwdata,
    /* verilator lint_on UNUSEDSIGNAL */
    output reg  [31:0]   prdata,
    output wire          pready,
    output wire          pslverr,
    output wire          irq,
    // configuration and commands
    output reg           flt_en,
    output reg           auto_rec,
    output wire          srst,       // EN = 0 or SOFT_RST pulse
    output wire [PW+1:0] div,        // 2 ticks in pclk cycles
    output reg  [TW-1:0] tout,
    output reg  [7:0]    txd,
    output wire          go,
    // status and events
    input  wire [7:0]    rxd,
    input  wire          busy,
    input  wire          own,
    input  wire          bus_busy,
    input  wire          rx_nack,
    input  wire          scl,
    input  wire          sda,
    input  wire [6:0]    ev          // {REC_FAIL, REC_DONE, BUS_STUCK, TIMEOUT, ARB_LOST, NACK, DONE}
);
    // 1 000 000 needs 20 bits; a narrower TIMEOUT starts at its largest value, never 0
    localparam [TW-1:0] TOUT_RST = (TW >= 20) ? 1000000 : {TW{1'b1}};

    localparam A_CTRL = 4'd0, A_PRESC = 4'd1, A_TOUT = 4'd2, A_TXD = 4'd3, A_RXD = 4'd4,
               A_CMD = 4'd5, A_STAT = 4'd6, A_FLAGS = 4'd7, A_INTEN = 4'd8, A_VER = 4'd9;

    reg [PW-1:0] presc;
    reg [7:0]    flags, int_en;
    reg          en, soft_rst;

    wire       wen = psel && penable && pwrite;
    wire [3:0] a   = paddr[5:2];
    wire [5:0] c   = pwdata[5:0];

    // effective prescaler and DIV = 2 * (PRESCALE + 1)
    wire [PW-1:0] p_eff = (presc < MIN_PRESCALE) ? MIN_PRESCALE[PW-1:0] : presc;
    assign div = {1'b0, p_eff, 1'b0} + {{PW{1'b0}}, 2'b10};

    wire legal = (c == 6'h05) || (c == 6'h07) || (c == 6'h20) ||
                 (own && (c == 6'h04 || c == 6'h06 || c == 6'h08 || c == 6'h18 ||
                          c == 6'h1A || c == 6'h02));
    wire cmd_wr = wen && (a == A_CMD);
    assign go      = cmd_wr && en && !busy && legal;
    wire   ev_rej  = cmd_wr && !go;

    assign srst    = !en || soft_rst;
    assign pready  = 1'b1;
    assign pslverr = 1'b0;
    assign irq     = |(flags & int_en);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            en       <= 1'b0;
            flt_en   <= 1'b0;
            auto_rec <= 1'b0;
            soft_rst <= 1'b0;
            presc    <= 'h7C;
            tout     <= TOUT_RST;
            txd      <= 8'd0;
            flags    <= 8'd0;
            int_en   <= 8'd0;
        end else begin
            soft_rst <= wen && (a == A_CTRL) && pwdata[2];
            if (wen) begin
                case (a)
                A_CTRL:  begin en <= pwdata[0]; flt_en <= pwdata[1]; auto_rec <= pwdata[3]; end
                A_PRESC: presc  <= pwdata[PW-1:0];
                A_TOUT:  if (pwdata[TW-1:0] != {TW{1'b0}}) tout <= pwdata[TW-1:0];
                A_TXD:   txd    <= pwdata[7:0];
                A_INTEN: int_en <= pwdata[7:0];
                default: ;
                endcase
            end
            // sticky flags: a new event wins over a clear in the same cycle
            if (soft_rst)
                flags <= 8'd0;
            else
                flags <= (flags & ~((wen && a == A_FLAGS) ? pwdata[7:0] : 8'd0)) | {ev_rej, ev};
        end
    end

    always @(*) begin
        case (a)
        A_CTRL:  prdata = {28'd0, auto_rec, 1'b0, flt_en, en};
        A_PRESC: prdata = {{(32-PW){1'b0}}, presc};
        A_TOUT:  prdata = {{(32-TW){1'b0}}, tout};
        A_TXD:   prdata = {24'd0, txd};
        A_RXD:   prdata = {24'd0, rxd};
        A_STAT:  prdata = {27'd0, sda, scl, rx_nack, bus_busy, busy};
        A_FLAGS: prdata = {24'd0, flags};
        A_INTEN: prdata = {24'd0, int_en};
        A_VER:   prdata = 32'h0000_0002;
        default: prdata = 32'd0;
        endcase
    end
endmodule
