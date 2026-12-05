#!/usr/bin/env bash
# Synthesize to sky130_fd_sc_hd: ./synth/run.sh
set -e
cd "$(dirname "$0")"
source ~/eda/setup.sh
export LIB=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
# cells the PDK keeps out of synthesis (OpenLane trims them from the synthesis library):
# no_synth.cells (clock buffers, delay cells, latches, scan flops, size-1 cells) and
# drc_exclude.cells (cells with layout DRC issues)
X=$PDK_ROOT/sky130A/libs.tech/openlane/sky130_fd_sc_hd
DONT_USE=$(cat $X/no_synth.cells $X/drc_exclude.cells | grep -v '^\s*$' | sort -u | sed 's/^/-dont_use /' | tr '\n' ' ')
mkdir -p reports netlist
sed -e "s|@LIB@|$LIB|g" -e "s|@DONT_USE@|$DONT_USE|g" synth.ys > reports/synth_resolved.ys
yosys -q -l reports/yosys.log -s reports/synth_resolved.ys
grep -E "dl[a-z]+_[0-9]" reports/stat.rpt && echo "latch found" || echo "no latch"
# pre-layout buffering: buffer trees for nets over max_fanout, then resizing (repair.tcl, ss library)
python3 fanout_tree.py netlist/i2c_master_top.yosys.v netlist/i2c_master_top.tree.v
L=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd
export TLEF=$L/techlef/sky130_fd_sc_hd__nom.tlef CLEF=$L/lef/sky130_fd_sc_hd.lef
export LIB=$L/lib/sky130_fd_sc_hd__ss_100C_1v60.lib
export DONT_USE_CELLS=$(cat $X/no_synth.cells $X/drc_exclude.cells | grep -v '^\s*$' | sort -u | tr '\n' ' ')
openroad -no_init -exit repair.tcl > reports/repair.log 2>&1
grep -E "Resized|Found" reports/repair.log || true
