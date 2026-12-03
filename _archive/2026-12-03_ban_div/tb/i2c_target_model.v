// Behavioral I2C target with fault knobs (spec §15.1). Register-style memory:
// the first written byte sets the pointer, later bytes are stored; reads return
// mem[ptr++]. With SADDR = 0x08 and mem[0x14..0x15] it stands in for the BQ76952
// direct-command read used in spec §4.1.
//   nack_at    : NACK the n-th written data byte (1-based), 0 = never
//   absent     : do not ACK the address
//   stretch_ns : hold SCL low this long after each ACK slot and before each read byte
//   sda_stuck  : hold SDA low (cleared by the interface timeout below)
//   scl_stuck  : hold SCL low
//   tout_ns    : SMBus/BQ76952-like interface reset when SCL stays low longer, 0 = never
// A target abandoned mid-read keeps driving its current bit until it sees more
// SCL falling edges, which is the AN-686 hang.
`timescale 1ns/1ps
module i2c_target_model #(
    parameter [6:0] SADDR = 7'h08
) (
    input  wire scl,
    input  wire sda,
    output wire scl_oe,
    output wire sda_oe
);
    reg [7:0] mem [0:255];
    reg [7:0] ptr;
    integer   nack_at    = 0;
    reg       absent     = 1'b0;
    integer   stretch_ns = 0;
    reg       sda_stuck  = 1'b0;
    reg       scl_stuck  = 1'b0;
    integer   tout_ns    = 0;
    integer   hold_ns    = 100;
    integer   n_resets   = 0;

    reg       s_scl_oe = 1'b0;
    reg       s_sda_oe = 1'b0;
    assign scl_oe = s_scl_oe | scl_stuck;
    assign sda_oe = s_sda_oe | sda_stuck;

    reg       got_start = 1'b0;
    reg [7:0] b;
    reg       ack;
    integer   nbytes, i;
    event     ev_s, ev_p, ev_rst;

    initial begin
        ptr = 8'd0;
        for (i = 0; i < 256; i = i + 1) mem[i] = 8'h00;
    end

    always @(negedge sda) if (scl === 1'b1) begin got_start = 1'b1; -> ev_s; end
    always @(posedge sda) if (scl === 1'b1) -> ev_p;

    // interface timeout: SCL low for more than tout_ns resets the interface
    always @(negedge scl) if (tout_ns > 0) begin : tmo
        fork : wt
            begin
                #(tout_ns);
                if (scl === 1'b0) begin
                    sda_stuck = 1'b0;
                    n_resets  = n_resets + 1;
                    -> ev_rst;
                end
                disable wt;
            end
            begin
                @(posedge scl);
                disable wt;
            end
        join
    end

    task recv(output [7:0] v);
        integer k;
        begin
            for (k = 7; k >= 0; k = k - 1) begin
                @(posedge scl);
                v[k] = sda;
            end
        end
    endtask

    task stretch;
        if (stretch_ns > 0) begin
            s_scl_oe = 1'b1;
            #(stretch_ns);
            s_scl_oe = 1'b0;
        end
    endtask

    initial begin
        forever begin
            if (!got_start) @(ev_s);
            got_start = 1'b0;
            fork : txn
                begin : body
                    recv(b);
                    if (b[7:1] == SADDR && !absent) begin
                        nbytes = 0;
                        @(negedge scl); #(hold_ns) s_sda_oe = 1'b1;     // ACK the address
                        @(negedge scl);
                        if (!b[0]) begin : wr_phase
                            #(hold_ns) s_sda_oe = 1'b0;
                            stretch;
                            forever begin
                                recv(b);
                                nbytes = nbytes + 1;
                                if (nbytes == 1) ptr = b;
                                else begin mem[ptr] = b; ptr = ptr + 8'd1; end
                                @(negedge scl); #(hold_ns) s_sda_oe = (nack_at != nbytes);
                                @(negedge scl); #(hold_ns) s_sda_oe = 1'b0;
                                stretch;
                            end
                        end else begin : rd_phase
                            forever begin
                                b   = mem[ptr];
                                ptr = ptr + 8'd1;
                                #(hold_ns) s_sda_oe = ~b[7];
                                stretch;
                                @(negedge scl);
                                for (i = 6; i >= 0; i = i - 1) begin
                                    #(hold_ns) s_sda_oe = ~b[i];
                                    @(negedge scl);
                                end
                                #(hold_ns) s_sda_oe = 1'b0;
                                @(posedge scl) ack = ~sda;
                                @(negedge scl);
                                if (!ack) disable body;                // controller NACK: done
                            end
                        end
                    end
                end
                begin : watch
                    @(ev_s or ev_p or ev_rst);
                    disable body;
                end
            join
            s_sda_oe = 1'b0;
            s_scl_oe = 1'b0;
        end
    end
endmodule
