// Bus-level timing checker against UM10204 Table 11 (Sm/Fm minimums), reused from v0.
// Measures on the resolved bus wires (rise time included in the model).
`timescale 1ns/1ps
module i2c_protocol_checker (
    input wire scl,
    input wire sda
);
    reg     fm      = 0;   // 0 = Standard-mode, 1 = Fast-mode
    reg     enable  = 0;   // enabled by the testbench after reset
    integer errors  = 0;

    realtime t_scl_fall = -1e9, t_scl_rise = -1e9, t_sda_chg = -1e9;
    realtime t_start = -1e9, t_stop = -1e9, t_prev_fall = -1e9;
    reg      after_start = 0;

    function real lim(input integer which);
        // 0 tLOW 1 tHIGH 2 tSU;STA 3 tHD;STA 4 tSU;STO 5 tSU;DAT 6 tBUF 7 period
        case (which)
            0: lim = fm ? 1300 : 4700;
            1: lim = fm ?  600 : 4000;
            2: lim = fm ?  600 : 4700;
            3: lim = fm ?  600 : 4000;
            4: lim = fm ?  600 : 4000;
            5: lim = fm ?  100 :  250;
            6: lim = fm ? 1300 : 4700;
            default: lim = fm ? 2500 : 10000;
        endcase
    endfunction

    task fail(input [8*16-1:0] name, input real meas, input real need);
        begin
            errors = errors + 1;
            $display("[CHK] %0t ns: %0s = %0.1f ns < %0.1f ns (%s)", $realtime, name, meas, need,
                     fm ? "Fm" : "Sm");
        end
    endtask

    always @(posedge scl) if (enable) begin
        if ($realtime - t_scl_fall < lim(0)) fail("tLOW", $realtime - t_scl_fall, lim(0));
        if (t_sda_chg > t_scl_fall && $realtime - t_sda_chg < lim(5))
            fail("tSU;DAT", $realtime - t_sda_chg, lim(5));
        t_scl_rise = $realtime;
    end

    always @(negedge scl) if (enable) begin
        if ($realtime - t_scl_rise < lim(1)) fail("tHIGH", $realtime - t_scl_rise, lim(1));
        if (after_start) begin
            if ($realtime - t_start < lim(3)) fail("tHD;STA", $realtime - t_start, lim(3));
            after_start = 0;
        end else if ($realtime - t_prev_fall < lim(7))
            fail("T_SCL", $realtime - t_prev_fall, lim(7));
        t_prev_fall = $realtime;
        t_scl_fall  = $realtime;
    end

    always @(sda) if (enable) begin
        if (scl === 1'b1) begin
            if (sda === 1'b0) begin  // START / repeated START
                if ($realtime - t_stop < lim(6))     fail("tBUF", $realtime - t_stop, lim(6));
                if ($realtime - t_scl_rise < lim(2)) fail("tSU;STA", $realtime - t_scl_rise, lim(2));
                t_start     = $realtime;
                after_start = 1;
            end else begin           // STOP
                if ($realtime - t_scl_rise < lim(4)) fail("tSU;STO", $realtime - t_scl_rise, lim(4));
                t_stop = $realtime;
            end
        end else
            t_sda_chg = $realtime;
    end
endmodule
