#!/usr/bin/env bash
# Gate-level simulation: the integration testbench TC-01..TC-22 on two copies of the netlist.
# ./synth/gls.sh   (run ./synth/run.sh first; log: synth/reports/gls.log)
set -e
cd "$(dirname "$0")"
source ~/eda/setup.sh
V=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/verilog
TB="../tb/integration/tb_i2c_master_top.v ../tb/common/model_apb_cpu.v ../tb/common/model_i2c_target.v ../tb/common/chk_i2c_timing.v"
iverilog -g2012 -Wno-timescale -DFUNCTIONAL -DUNIT_DELAY=#1 -s tb_i2c_master_top -o gls.vvp \
    $V/primitives.v $V/sky130_fd_sc_hd.v netlist/i2c_master_top.syn.v $TB
vvp -n gls.vvp | tee reports/gls.log
