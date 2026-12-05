#!/usr/bin/env bash
# STA on the Yosys netlist against i2c_min.sdc, three corners: ./synth/sta.sh
# (reports: synth/reports/sta_<corner>.rpt). The netlist is mapped with the tt
# library; ss and ff reuse it with that corner's timing. SDC=<file> overrides
# the constraint file (used by sweep.sh).
set -e
cd "$(dirname "$0")"
source ~/eda/setup.sh
L=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd
export TLEF=$L/techlef/sky130_fd_sc_hd__nom.tlef CLEF=$L/lef/sky130_fd_sc_hd.lef
export SDC=${SDC:-i2c_min.sdc}
OUT=${OUT:-reports}
mkdir -p "$OUT"
for c in tt_025C_1v80 ss_100C_1v60 ff_n40C_1v95; do
    export LIB=$L/lib/sky130_fd_sc_hd__$c.lib
    openroad -no_init -exit sta.tcl > "$OUT/sta_$c.rpt" 2>&1
    setup=$(awk '/^worst slack max/{print $4}' "$OUT/sta_$c.rpt")
    hold=$(awk '/^worst slack min/{print $4}' "$OUT/sta_$c.rpt")
    printf "%-14s setup %8s ns   hold %8s ns\n" "$c" "$setup" "$hold"
done
