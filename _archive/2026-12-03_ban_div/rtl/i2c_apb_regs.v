// APB3 register block: 5 registers, no wait states, no error responses.
//   0x00 CTRL   RW  [0] EN
//   0x04 DIV    RW  [15:0] pclk cycles per SCL half period (reset 250: 100 kHz at 50 MHz)
//   0x08 TOUT   RW  [23:0] timeout in us (reset 25 000 = 25 ms)
//   0x0C DATA   W: [7:0] byte to send   R: [7:0] last byte read
//   0x10 CMD    W: [0] STA [1] STO [2] WR [3] RD [4] NACK [5] RECOVER
//        STATUS R: [0] BUSY [1] RX_NACK [2] ARB_LOST [3] TIMEOUT [4] BUS_STUCK
//                  [5] REC_FAIL [6] OWN [7] BUS_BUSY [8] SCL [9] SDA
// DIV and TOUT writes are ignored while BUSY. A CMD write starts a command only
// when EN = 1, BUSY = 0 and the bit pattern is legal; otherwise it is ignored.
// Legal: STA+WR[+STO], WR[+STO], RD[+NACK][+STO], STO, RECOVER. Without STA the
// core must already hold the bus (OWN = 1).
module i2c_apb_regs (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        psel,
    input  wire        penable,
    input  wire        pwrite,
    /* verilator lint_off UNUSEDSIGNAL */
    input  wire [7:0]  paddr,      // byte address, word aligned: only [4:2] decoded
    input  wire [31:0] pwdata,
    /* verilator lint_on UNUSEDSIGNAL */
    output reg  [31:0] prdata,
    output wire        pready,
    output wire        pslverr,
    output reg         en,
    output reg  [15:0] div,
    output reg  [23:0] tout,
    output reg  [7:0]  txd,
    output wire        go,
    input  wire [7:0]  rxd,
    input  wire        busy,
    input  wire        rx_nack,
    input  wire        arb_lost,
    input  wire        timeout,
    input  wire        bus_stuck,
    input  wire        rec_fail,
    input  wire        own,
    input  wire        bus_busy,
    input  wire        scl,
    input  wire        sda
);
    localparam A_CTRL = 3'd0, A_DIV = 3'd1, A_TOUT = 3'd2, A_DATA = 3'd3, A_CMD = 3'd4;

    wire       wen = psel && penable && pwrite;
    wire [2:0] a   = paddr[4:2];
    wire       c_sta = pwdata[0], c_wr = pwdata[2], c_rd = pwdata[3],
               c_nack = pwdata[4], c_rec = pwdata[5];

    wire legal_xfer = !c_rec && (c_wr ^ c_rd) && (!c_sta || c_wr) && (!c_nack || c_rd)
                      && (c_sta || own);
    wire legal_stop = (pwdata[5:0] == 6'b000010) && own;
    wire legal_rec  = (pwdata[5:0] == 6'b100000);

    assign go      = wen && (a == A_CMD) && en && !busy && (legal_xfer || legal_stop || legal_rec);
    assign pready  = 1'b1;
    assign pslverr = 1'b0;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            en   <= 1'b0;
            div  <= 16'd250;
            tout <= 24'd25000;
            txd  <= 8'd0;
        end else if (wen) begin
            case (a)
            A_CTRL: en <= pwdata[0];
            A_DIV:  if (!busy) div  <= pwdata[15:0];
            A_TOUT: if (!busy) tout <= pwdata[23:0];
            A_DATA: txd <= pwdata[7:0];
            default: ;
            endcase
        end
    end

    always @(*) begin
        case (a)
        A_CTRL:  prdata = {31'd0, en};
        A_DIV:   prdata = {16'd0, div};
        A_TOUT:  prdata = {8'd0, tout};
        A_DATA:  prdata = {24'd0, rxd};
        A_CMD:   prdata = {22'd0, sda, scl, bus_busy, own, rec_fail, bus_stuck, timeout,
                           arb_lost, rx_nack, busy};
        default: prdata = 32'd0;
        endcase
    end
endmodule
