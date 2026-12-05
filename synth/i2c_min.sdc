# Timing constraints of the minimal I2C master (i2c_master_top), sky130_fd_sc_hd.
# Used by OpenSTA (synth/sta.tcl). Yosys/ABC only understands the driving cell
# and the output load, which are copied into synth/abc.constr.
# Every number is explained in docs/rang_buoc_timing.html.
# Units follow the liberty files: ns, pF.

# ---------------------------------------------------------------- 1. clock
# pclk = APB clock, 50 MHz (spec: PRESCALE reset 124 gives 100 kHz at 50 MHz).
create_clock -name pclk -period 20.000 [get_ports pclk]
# Pre-CTS clock: ideal network, 0.15 ns clock edge, 5 % on-chip variation and
# 0.25 ns setup uncertainty (jitter + future clock-tree skew): OpenLane defaults.
# Hold compares data with the same clock edge, so jitter cancels and only skew
# is left: 0.20 ns, the clock-tree skew target OpenLane used for sky130.
set_clock_uncertainty -setup 0.250 [get_clocks pclk]
set_clock_uncertainty -hold  0.200 [get_clocks pclk]
set_clock_transition  0.150 [get_clocks pclk]
set_timing_derate -early 0.95
set_timing_derate -late  1.05

# ---------------------------------------------------------------- 2. environment
# Every input but the clock is driven by an inv_2 and every output drives
# 33.442 fF (the input pin of an inv_16): the sky130 PDK defaults for OpenLane.
# Net capacitance before layout comes from the liberty wire-load table.
set in_ports [list]
foreach p [all_inputs] {
    if {[get_name $p] ne "pclk"} { lappend in_ports $p }
}
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin Y $in_ports
set_load 0.033442 [all_outputs]
set_wire_load_mode top
set_wire_load_model -name Small

# ---------------------------------------------------------------- 3. APB, reset, irq
# The APB bridge launches PSEL/PENABLE/PWRITE/PADDR/PWDATA and captures PRDATA
# on the rising edge of pclk. Budget: 30 % of the period (6 ns) belongs to the
# logic outside the core on each side.
# Min input delay 0.20 ns: the inputs come from sky130 flops, whose fastest
# clock-to-Q is 0.22 ns (ff corner, light load), minus the 5 % early derate.
# Min output delay 0: an outside sky130 flop needs about 0 ns of hold.
set apb_in  [get_ports {psel penable pwrite paddr[*] pwdata[*]}]
set apb_out [get_ports {prdata[*] pready pslverr}]
set_input_delay  -max 6.000 -clock pclk $apb_in
set_input_delay  -min 0.200 -clock pclk $apb_in
set_output_delay -max 6.000 -clock pclk $apb_out
set_output_delay -min 0.000 -clock pclk $apb_out
# presetn: asserted at any time, released on a pclk edge by the system reset
# synchronizer flop (spec 11.1), so it is timed like an APB input: recovery and
# removal at every flop.
set_input_delay  -max 6.000 -clock pclk [get_ports presetn]
set_input_delay  -min 0.200 -clock pclk [get_ports presetn]
# irq goes to the interrupt controller, sampled on pclk like PRDATA.
set_output_delay -max 6.000 -clock pclk [get_ports irq]
set_output_delay -min 0.000 -clock pclk [get_ports irq]

# ---------------------------------------------------------------- 4. I2C pads
# scl_i/sda_i come from the bus, asynchronous to pclk. Each enters a 2-flop
# synchronizer (i2c_in_filt): the first flop may go metastable and the second
# one gives it a full cycle to settle, so there is no setup or hold to meet.
# Only the wire from the pin to the first flop is bounded to one cycle, which
# also leaves no endpoint without a constraint.
set_input_delay 0.000 -clock pclk [get_ports {scl_i sda_i}]
set_max_delay   20.000 -from [get_ports {scl_i sda_i}]
set_false_path  -hold  -from [get_ports {scl_i sda_i}]
# scl_oe/sda_oe drive the open-drain pads. The core changes SDA at least one
# tick (>= 5 pclk cycles) away from an SCL edge, so a flop-to-pad delay of up
# to one pclk cycle keeps the bus order. Output delay 0 = the path must fit in
# one cycle. No flop outside samples these pins, so there is no hold check.
# scl_o/sda_o are tied to 0 and are listed only so that every port is covered.
set i2c_out [get_ports {scl_oe sda_oe scl_o sda_o}]
set_output_delay 0.000 -clock pclk $i2c_out
set_false_path -hold -to $i2c_out

# ---------------------------------------------------------------- 5. design rules
# sky130 PDK defaults for OpenLane; max capacitance comes from each liberty pin.
set_max_transition 0.750 [current_design]
set_max_fanout     10    [current_design]
