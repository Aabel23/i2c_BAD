# STA of the synthesized netlist against i2c_min.sdc, one corner per run (LIB, SDC from sta.sh).
# Reports: constraint coverage, worst path per path group (setup and hold), recovery
# and removal on the async resets, minimum clock period, power, design-rule checks, and two structural checks on
# the I2C pins (glitch-free pad enables, nothing in front of the synchronizers).
read_lef $::env(TLEF)
read_lef $::env(CLEF)
read_liberty $::env(LIB)
read_verilog netlist/i2c_master_top.syn.v
link_design i2c_master_top
read_sdc $::env(SDC)

# path groups by start and end point (reporting only, no timing change); paths from
# presetn stay in OpenSTA's own "asynchronous" group (recovery and removal checks)
set data_in [list]
foreach p [all_inputs] {
    if {[lsearch {pclk presetn} [get_name $p]] < 0} { lappend data_in $p }
}
group_path -name in2reg  -from $data_in -to [all_registers -data_pins]
group_path -name reg2out -from [all_registers -clock_pins] -to [all_outputs]
group_path -name in2out  -from $data_in -to [all_outputs]
group_path -name reg2reg -from [all_registers -clock_pins] -to [all_registers -data_pins]

puts "\n=== clock"
report_clock_properties

puts "\n=== constraint coverage (check_setup -verbose: empty = every endpoint constrained)"
check_setup -verbose

puts "\n=== setup: worst path of each group"
report_checks -path_delay max -group_path_count 1 -fields {slew cap fanout} -digits 3
puts "\n=== hold: worst path of each group"
report_checks -path_delay min -group_path_count 1 -fields {slew cap fanout} -digits 3

puts "\n=== slack summary"
foreach g {in2reg reg2out in2out reg2reg asynchronous} {
    foreach {mm name} {max setup min hold} {
        set paths [find_timing_paths -path_delay $mm -path_group $g -group_path_count 1]
        if {[llength $paths] == 0} {
            puts [format "%-13s %-5s  (no path)" $g $name]
        } else {
            set p [lindex $paths 0]
            puts [format "%-13s %-5s  slack %8.3f ns  %s -> %s" $g $name [get_property $p slack] \
                [get_full_name [get_property $p startpoint]] [get_full_name [get_property $p endpoint]]]
        }
    }
}
report_wns
report_tns
report_worst_slack -max
report_worst_slack -min

puts "\n=== fastest clock: minimum period over every path (I/O delays fixed as in the SDC)"
report_clock_min_period
puts "\n=== power, vectorless: data inputs toggle in 10 % of cycles, activity propagated through the logic"
set_power_activity -input -activity 0.1
set_power_activity -input_ports [get_ports pclk] -activity 2
report_power

puts "\n=== design rules (violators only)"
report_check_types -max_slew -max_capacitance -max_fanout -violators

# follow single-input cells (buffers, inverters) back from a net to its real driver
proc real_driver {net} {
    while 1 {
        set drv ""
        foreach pin [get_pins -of_objects $net] {
            if {[get_property $pin direction] eq "output"} { set drv $pin }
        }
        if {$drv eq ""} { return "port" }
        set cell [get_cells -of_objects $drv]
        set ref  [get_property $cell ref_name]
        if {![regexp {__(buf|clkbuf|inv|clkinv)_} $ref]} { return "$ref ([get_full_name $cell])" }
        set net [get_nets -of_objects [get_pins -of_objects $cell -filter "direction==input"]]
    }
}

puts "\n=== I2C pins"
foreach p {scl_oe sda_oe} {
    puts [format "%-7s driven by %s" $p [real_driver [get_nets $p]]]
}
foreach p {scl_i sda_i} {
    set loads {}
    foreach pin [get_pins -of_objects [get_nets $p]] {
        lappend loads "[get_property [get_cells -of_objects $pin] ref_name]/[get_name $pin]"
    }
    puts [format "%-7s loads %s" $p [join $loads ", "]]
}
exit
