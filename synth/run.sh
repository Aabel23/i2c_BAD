#!/usr/bin/env bash
# Synthesize to sky130_fd_sc_hd: ./synth/run.sh
set -e
cd "$(dirname "$0")"
source ~/eda/setup.sh
export LIB=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
mkdir -p reports netlist
sed "s|@LIB@|$LIB|g" synth.ys > reports/synth_resolved.ys
yosys -q -l reports/yosys.log -s reports/synth_resolved.ys
grep -iE "latch" reports/yosys.log | grep -v "No latch" | head || true
