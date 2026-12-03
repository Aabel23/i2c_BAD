// I2C input synchronizer + glitch filter (FR-06, FR-07).
// SYNC flip-flops bring the pad level into the pclk domain. With the filter on,
// the output only follows the input after it has differed for FILT consecutive
// clocks (FILT=3 @50 MHz rejects pulses shorter than 60 ns; Fm spike: 50 ns).
// With the filter off, the synchronized level goes straight through.
module i2c_in_filt #(
    parameter SYNC = 2,
    parameter FILT = 3
) (
    input  wire clk,
    input  wire rst_n,
    input  wire en,       // CTRL.FLT_EN
    input  wire din,      // asynchronous pad input
    output reg  dout      // synchronized (and filtered) level
);
    reg [SYNC-1:0] sync;
    reg [3:0]      cnt;
    wire           s = sync[SYNC-1];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync <= {SYNC{1'b1}};
            cnt  <= 4'd0;
            dout <= 1'b1;
        end else begin
            sync <= {sync[SYNC-2:0], din};
            if (!en || s == dout) begin
                dout <= s;
                cnt  <= 4'd0;
            end else if (cnt == FILT - 1) begin
                dout <= s;
                cnt  <= 4'd0;
            end else
                cnt <= cnt + 4'd1;
        end
    end
endmodule
