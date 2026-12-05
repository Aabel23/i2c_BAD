# Run from the repository root
# Optional overrides: LIB, NETLIST, SDC
set root_dir [pwd]
set script_dir [file join $root_dir synth]
set lib_file [file join $root_dir lib sky130_fd_sc_hd__tt_025C_1v80.lib]
set netlist_file [file join $script_dir netlist i2c_master_top.syn.v]
set sdc_file [file join $script_dir i2c_codespaces.sdc]
if {[info exists ::env(LIB)]} {set lib_file $::env(LIB)}
if {[info exists ::env(NETLIST)]} {set netlist_file $::env(NETLIST)}
if {[info exists ::env(SDC)]} {set sdc_file $::env(SDC)}
if {[catch {
    foreach path [list $lib_file $netlist_file $sdc_file] {
        if {![file isfile $path]} {error "File not found: $path"}
    }
    puts "LIB: $lib_file"
    puts "NETLIST: $netlist_file"
    puts "SDC: $sdc_file"
    read_liberty $lib_file
    read_verilog $netlist_file
    link_design i2c_master_top
    read_sdc $sdc_file
    puts "\n=== Clock ==="
    report_clock_properties
    puts "\n=== Port groups ==="
    foreach {label ports expected} [list \
        APB_INPUT $apb_in 43 SYNC_OUTPUT $sync_out 35 \
        I2C_INPUT $i2c_in 2 I2C_OUTPUT $i2c_out 4] {
        set count [llength $ports]
        puts "$label: $count / $expected bits"
        if {$count != $expected} {error "Port group $label does not match RTL"}
    }
    puts "\n=== Constraint coverage ==="
    check_setup -verbose
    puts "\n=== Setup / maximum delay ==="
    report_checks -path_delay max -digits 3
    puts "\n=== Hold / minimum delay ==="
    report_checks -path_delay min -digits 3
    puts "\n=== Summary ==="
    report_wns
    report_tns
    puts "\n=== Timing and design-rule summary ==="
    report_check_types
    puts "\nSTA completed. Inspect coverage, timing and electrical reports."
} message]} {
    puts stderr "ERROR: $message"
    exit 1
}
exit 0