# STA (minimal core): 50 MHz, tt_025C_1v80, ideal clock, APB I/O budgeted at 30% of the period
read_lef $::env(TLEF)
read_lef $::env(CLEF)
read_liberty $::env(LIB)
read_verilog netlist/i2c_master_top.syn.v
link_design i2c_master_top
create_clock -name pclk -period 20.0 [get_ports pclk]
set_input_delay  6.0 -clock pclk [delete_from_list [all_inputs] [get_ports {pclk presetn}]]
set_output_delay 6.0 -clock pclk [all_outputs]
set_load 0.02 [all_outputs]
set_driving_cell -lib_cell sky130_fd_sc_hd__buf_2 [delete_from_list [all_inputs] [get_ports pclk]]
report_checks -path_delay max -digits 3
report_checks -path_delay min -digits 3
report_wns
report_tns
report_worst_slack -max
report_worst_slack -min
exit
