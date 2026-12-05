# Pre-layout design-rule repair (synth/run.sh, after Yosys and fanout_tree.py).
# fanout_tree.py has already given every net over max_fanout a buffer tree
# (presetn: 263 flop resets). repair_design resizes whatever still breaks
# max_transition or max_capacitance of i2c_min.sdc, with the slow-corner
# library so the faster corners pass too. Cells come from the same allowed
# list as synthesis. Before layout there is no wire length, so a 20 % slew and
# capacitance margin stands in for the wires; the real reset tree is rebuilt
# during place and route. With a fast reset tree the removal check (reset must
# be released at least the library removal time after the clock edge, 0.71 ns
# at ss) fails, so repair_timing -hold adds delay where it is cheapest.
read_lef $::env(TLEF)
read_lef $::env(CLEF)
read_liberty $::env(LIB)
read_verilog netlist/i2c_master_top.tree.v
link_design i2c_master_top
read_sdc i2c_min.sdc
set_dont_use [concat {sky130_fd_sc_hd__lpflow_* sky130_fd_sc_hd__buf_1} $::env(DONT_USE_CELLS)]
repair_design -slew_margin 20 -cap_margin 20
# removal of the reset release needs the reset tree to be slow enough: add hold delay
repair_timing -hold -hold_margin 0.05
report_check_types -max_slew -max_capacitance -max_fanout -violators
report_design_area
report_cell_usage
write_verilog netlist/i2c_master_top.syn.v
exit
