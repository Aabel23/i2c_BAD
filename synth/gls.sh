#!/usr/bin/env bash
# Gate-level simulation: the full testbench TC-01..TC-22 on two copies of the netlist.
# ./synth/gls.sh   (run ./synth/run.sh first; log: synth/reports/gls.log)
set -e
cd "$(dirname "$0")"
source ~/eda/setup.sh
V=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/verilog
TB="../tb/tb_i2c_min.v ../tb/apb_bfm.v ../tb/i2c_target_model.v ../tb/i2c_protocol_checker.v"
iverilog -g2012 -Wno-timescale -DFUNCTIONAL -DUNIT_DELAY=#1 -s tb_i2c_min -o gls.vvp \
    $V/primitives.v $V/sky130_fd_sc_hd.v netlist/i2c_master_top.syn.v $TB
vvp -n gls.vvp | tee reports/gls.log
