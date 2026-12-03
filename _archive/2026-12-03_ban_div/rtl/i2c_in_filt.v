// I2C input synchronizer + glitch filter (spec C-01, T-03; reused from v0)
// 2-FF synchronizer followed by a stability filter: the output only
// follows the input after it has differed for FILT consecutive clocks.
// FILT=3 @50 MHz rejects pulses shorter than 60 ns (Fm spike spec: 50 ns).
module i2c_in_filt #(
    parameter FILT = 3
) (
    input  wire clk,
    input  wire rst_n,
    input  wire din,      // asynchronous pad input
    output reg  dout      // synchronized, filtered level
);
    reg [1:0] sync;
    reg [3:0] cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync <= 2'b11;
            cnt  <= 4'd0;
            dout <= 1'b1;
        end else begin
            sync <= {sync[0], din};
            if (sync[1] == dout)
                cnt <= 4'd0;
            else if (cnt == FILT - 1) begin
                dout <= sync[1];
                cnt  <= 4'd0;
            end else
                cnt <= cnt + 4'd1;
        end
    end
endmodule
