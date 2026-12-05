// Self-recovering I2C master IP (docs/i2c_min.html, following the team's draft spec v0.1):
// byte commands, clock stretching with timeout, bus-stuck detection, 9-pulse bus
// recovery, multi-master arbitration, APB3 registers with sticky flags and a level
// interrupt. v0.3 adds a STOP on NACK, a bound on how long the core holds the bus
// waiting for the CPU, a TIMEOUT that cannot be turned off, and a STOP attempt on
// every recovery pulse. One clock domain (pclk). Open-drain pads: the core only pulls low
// (scl_oe/sda_oe = 1); scl_o/sda_o are tied to 0 and the board pull-ups make the high level.
module i2c_master_top #(
    parameter PRESCALE_W   = 16,
    parameter TIMEOUT_W    = 24,
    parameter SYNC_STAGES  = 2,
    parameter FILTER_DEPTH = 3,
    parameter MIN_PRESCALE = 4,
    parameter IDLE_CYC     = 2500   // 50 us at 50 MHz: idle lines clear BUS_BUSY
) (
    input  wire        pclk,
    input  wire        presetn,
    // APB3
    input  wire        psel,
    input  wire        penable,
    input  wire        pwrite,
    input  wire [7:0]  paddr,
    input  wire [31:0] pwdata,
    output wire [31:0] prdata,
    output wire        pready,
    output wire        pslverr,
    output wire        irq,
    // I2C
    input  wire        scl_i,
    input  wire        sda_i,
    output wire        scl_o,
    output wire        sda_o,
    output wire        scl_oe,
    output wire        sda_oe
);
    localparam DW = PRESCALE_W + 2;

    wire                 flt_en, auto_rec, srst, go, busy, own, rx_nack;
    wire [DW-1:0]        div;
    wire [TIMEOUT_W-1:0] tout;
    wire [7:0]           txd, rxd;
    wire                 ev_done, ev_nack, ev_arb, ev_tout, ev_stuck, ev_rdone, ev_rfail;
    wire                 scl_f, sda_f, bus_busy, bus_free, stuck;
    wire [1:0]           be_cmd, be_err;
    wire                 be_valid, be_wbit, be_chk, be_done, be_rbit;

    assign scl_o = 1'b0;
    assign sda_o = 1'b0;

    i2c_apb_regs #(.PW(PRESCALE_W), .TW(TIMEOUT_W), .MIN_PRESCALE(MIN_PRESCALE)) u_regs (
        .clk(pclk), .rst_n(presetn),
        .psel(psel), .penable(penable), .pwrite(pwrite), .paddr(paddr), .pwdata(pwdata),
        .prdata(prdata), .pready(pready), .pslverr(pslverr), .irq(irq),
        .flt_en(flt_en), .auto_rec(auto_rec), .srst(srst), .div(div), .tout(tout),
        .txd(txd), .go(go), .rxd(rxd), .busy(busy), .own(own), .bus_busy(bus_busy),
        .rx_nack(rx_nack), .scl(scl_f), .sda(sda_f),
        .ev({ev_rfail, ev_rdone, ev_stuck, ev_tout, ev_arb, ev_nack, ev_done})
    );

    i2c_byte_ctrl #(.TW(TIMEOUT_W)) u_ctrl (
        .clk(pclk), .rst_n(presetn), .srst(srst), .tout(tout),
        .go(go), .c_sta(pwdata[0]), .c_sto(pwdata[1]), .c_wr(pwdata[2]), .c_rd(pwdata[3]),
        .c_nack(pwdata[4]), .c_rec(pwdata[5]), .auto_rec(auto_rec), .txd(txd), .rxd(rxd),
        .busy(busy), .own(own), .rx_nack(rx_nack),
        .ev_done(ev_done), .ev_nack(ev_nack), .ev_arb(ev_arb), .ev_tout(ev_tout),
        .ev_stuck(ev_stuck), .ev_rdone(ev_rdone), .ev_rfail(ev_rfail),
        .be_cmd(be_cmd), .be_valid(be_valid), .be_wbit(be_wbit), .be_chk(be_chk),
        .be_done(be_done), .be_rbit(be_rbit), .be_err(be_err),
        .bus_free(bus_free), .stuck(stuck), .scl(scl_f), .sda(sda_f)
    );

    i2c_bit_engine #(.DW(DW), .TW(TIMEOUT_W)) u_bit (
        .clk(pclk), .rst_n(presetn), .srst(srst),
        .div(div), .tout(tout),
        .cmd(be_cmd), .cmd_valid(be_valid), .wbit(be_wbit), .chk(be_chk),
        .done(be_done), .rbit(be_rbit), .err(be_err),
        .scl(scl_f), .sda(sda_f), .scl_oe(scl_oe), .sda_oe(sda_oe)
    );

    i2c_bus_mon #(.DW(DW), .TW(TIMEOUT_W), .IDLE_CYC(IDLE_CYC)) u_mon (
        .clk(pclk), .rst_n(presetn), .div(div), .tout(tout),
        .scl(scl_f), .sda(sda_f), .drive(scl_oe | sda_oe),
        .busy(bus_busy), .bus_free(bus_free), .stuck(stuck)
    );

    i2c_in_filt #(.SYNC(SYNC_STAGES), .FILT(FILTER_DEPTH)) u_fscl (
        .clk(pclk), .rst_n(presetn), .en(flt_en), .din(scl_i), .dout(scl_f));
    i2c_in_filt #(.SYNC(SYNC_STAGES), .FILT(FILTER_DEPTH)) u_fsda (
        .clk(pclk), .rst_n(presetn), .en(flt_en), .din(sda_i), .dout(sda_f));

`ifdef FORMAL
    // Properties proved by SymbiYosys (tb/formal/i2c_min.sby) for every input
    // sequence: APB, scl_i and sda_i are left completely free. Reset once at start.
    reg f_past = 1'b0;
    always @(posedge pclk) f_past <= 1'b1;
    always @(*) assume (presetn == f_past);

    wire [5:0] f_res = {ev_done, ev_arb, ev_tout, ev_stuck, ev_rdone, ev_rfail};
    wire       f_end = ev_done | ev_arb | ev_tout | ev_rdone | ev_rfail;

    always @(*) if (presetn) begin
        // F2 idle without the bus: both lines released
        if (!busy && !own) assert (!scl_oe && !sda_oe);
        // F3 idle holding the bus (no STOP yet): SCL held low
        if (!busy && own)  assert (scl_oe);
        // F5 errors and recovery results leave both lines released
        if (ev_arb || ev_tout || ev_rdone || ev_rfail || (ev_stuck && !busy))
            assert (!scl_oe && !sda_oe);
        // NACK only comes with DONE
        if (ev_nack) assert (ev_done);
    end

    always @(posedge pclk) if (f_past && $past(presetn)) begin
        // F1 EN = 0 or SOFT_RST releases both lines at the next clock
        if ($past(srst)) assert (!scl_oe && !sda_oe);
        // F4 a command that ends (not by srst) ends with exactly one result,
        // and a result only appears when a command ends
        if ($past(busy) && !busy && !$past(srst))
            assert (f_res != 6'd0 && (f_res & (f_res - 6'd1)) == 6'd0);
        if (f_end) assert ($past(busy) && !busy);
        if (ev_stuck) assert ($past(busy));
    end

    // reachability: the error branches of F4 and F5 are not vacuous. DONE and
    // REC_FAIL need a whole byte or nine STOP attempts (over 100 cycles even at
    // the smallest tick), too deep for BMC here; TC-05 and TC-11 reach them
    always @(posedge pclk) if (f_past) begin
        cover (ev_arb);
        cover (ev_tout);
        cover (ev_stuck);
        cover (ev_rdone);
    end
`endif
endmodule
