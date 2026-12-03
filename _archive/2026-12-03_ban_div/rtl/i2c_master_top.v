// Minimal I2C master with bus-hang handling and multi-master arbitration,
// APB3 slave interface (docs/spec_min.html). One clock domain (pclk).
// Pads: the core only pulls low (scl_oe/sda_oe = 1); board pull-ups make the high level.
module i2c_master_top #(
    parameter CLK_PER_US = 50      // pclk frequency in MHz, fixed at synthesis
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
    // I2C
    input  wire        scl_i,
    input  wire        sda_i,
    output wire        scl_oe,
    output wire        sda_oe
);
    wire        en, go, busy, own, rx_nack, arb_lost, timeout, bus_stuck, rec_fail;
    wire [15:0] div;
    wire [23:0] tout;
    wire [7:0]  txd, rxd;
    wire        scl_f, sda_f, tick, bus_busy, bus_free, stuck;
    wire [1:0]  be_cmd, be_err;
    wire        be_valid, be_wbit, be_chk, be_done, be_rbit;

    wire srst = !en;

    i2c_apb_regs u_regs (
        .clk(pclk), .rst_n(presetn),
        .psel(psel), .penable(penable), .pwrite(pwrite), .paddr(paddr), .pwdata(pwdata),
        .prdata(prdata), .pready(pready), .pslverr(pslverr),
        .en(en), .div(div), .tout(tout), .txd(txd), .go(go), .rxd(rxd),
        .busy(busy), .rx_nack(rx_nack), .arb_lost(arb_lost), .timeout(timeout),
        .bus_stuck(bus_stuck), .rec_fail(rec_fail), .own(own), .bus_busy(bus_busy),
        .scl(scl_f), .sda(sda_f)
    );

    i2c_byte_ctrl u_ctrl (
        .clk(pclk), .rst_n(presetn), .srst(srst),
        .go(go), .c_sta(pwdata[0]), .c_sto(pwdata[1]), .c_wr(pwdata[2]), .c_rd(pwdata[3]),
        .c_nack(pwdata[4]), .c_rec(pwdata[5]), .txd(txd), .rxd(rxd),
        .busy(busy), .own(own), .rx_nack(rx_nack), .arb_lost(arb_lost), .timeout(timeout),
        .bus_stuck(bus_stuck), .rec_fail(rec_fail),
        .be_cmd(be_cmd), .be_valid(be_valid), .be_wbit(be_wbit), .be_chk(be_chk),
        .be_done(be_done), .be_rbit(be_rbit), .be_err(be_err),
        .bus_free(bus_free), .stuck(stuck), .scl(scl_f)
    );

    i2c_bit_engine u_bit (
        .clk(pclk), .rst_n(presetn), .srst(srst),
        .div(div), .tout(tout), .tick(tick),
        .cmd(be_cmd), .cmd_valid(be_valid), .wbit(be_wbit), .chk(be_chk),
        .done(be_done), .rbit(be_rbit), .err(be_err),
        .scl(scl_f), .sda(sda_f), .scl_oe(scl_oe), .sda_oe(sda_oe)
    );

    i2c_bus_mon #(.CLK_PER_US(CLK_PER_US)) u_mon (
        .clk(pclk), .rst_n(presetn), .div(div), .tout(tout),
        .scl(scl_f), .sda(sda_f), .drive(scl_oe | sda_oe),
        .tick(tick), .busy(bus_busy), .bus_free(bus_free), .stuck(stuck)
    );

    i2c_in_filt #(.FILT(3)) u_fscl (.clk(pclk), .rst_n(presetn), .din(scl_i), .dout(scl_f));
    i2c_in_filt #(.FILT(3)) u_fsda (.clk(pclk), .rst_n(presetn), .din(sda_i), .dout(sda_f));
endmodule
