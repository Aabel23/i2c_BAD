# i2c_master_top / SKY130 HD / pre-CTS
# Units: ns, pF
create_clock -name pclk -period 20.000 [get_ports pclk]
set_clock_uncertainty -setup 0.250 [get_clocks pclk]
set_clock_uncertainty -hold 0.200 [get_clocks pclk]
set_clock_transition 0.150 [get_clocks pclk]
set_timing_derate -early 0.95
set_timing_derate -late 1.05
# Core-side input drivers and output loads
set input_ports [list]
foreach port [all_inputs] {
    if {[get_name $port] ne "pclk"} {lappend input_ports $port}
}
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin Y $input_ports
set_load 0.033442 [all_outputs]
set_wire_load_mode top
set_wire_load_model -name Small
# APB and interrupt: synchronous to pclk
set apb_in [get_ports {psel penable pwrite paddr[*] pwdata[*]}]
set sync_out [get_ports {prdata[*] pready pslverr irq}]
set_input_delay -clock pclk -max 6.000 $apb_in
set_input_delay -clock pclk -min 0.200 $apb_in
set_output_delay -clock pclk -max 6.000 $sync_out
set_output_delay -clock pclk -min 0.000 $sync_out
# External reset release must be synchronous to pclk
set_input_delay -clock pclk -max 6.000 [get_ports presetn]
set_input_delay -clock pclk -min 0.200 [get_ports presetn]
# Asynchronous inputs: budget to the first synchronizer stage
set i2c_in [get_ports {scl_i sda_i}]
set_input_delay -clock pclk -max 0.000 $i2c_in
set_input_delay -clock pclk -min 0.000 $i2c_in
set_max_delay 20.000 -from $i2c_in
set_false_path -hold -from $i2c_in
# Open-drain pad controls and constant-zero outputs
set i2c_out [get_ports {scl_oe sda_oe scl_o sda_o}]
set_output_delay -clock pclk -max 0.000 $i2c_out
set_output_delay -clock pclk -min 0.000 $i2c_out
set_false_path -hold -to $i2c_out
# Electrical targets
set_max_transition 0.750 [current_design]
set_max_fanout 10 [current_design]