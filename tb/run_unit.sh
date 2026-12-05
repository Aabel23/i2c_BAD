#!/usr/bin/env bash
# Unit check: one self-checking testbench per RTL module, tb/unit/tb_<module>.v compiled
# with rtl/<module>.v alone. RTL only: the netlist is flat, so the modules no longer
# exist there. Passes only when all five testbenches print "ALL n TESTS PASS".
#   tb/run_unit.sh   (log: log/rtl/unit.log)
set -euo pipefail
cd "$(dirname "$0")/.."
source ~/eda/setup.sh
mkdir -p tb/build log/rtl
MODS="i2c_in_filt i2c_bus_mon i2c_bit_engine i2c_byte_ctrl i2c_apb_regs"
: > log/rtl/unit.log
for m in $MODS; do
    iverilog -g2012 -Wall -Wno-timescale -s tb_$m -o tb/build/tb_$m.vvp tb/unit/tb_$m.v rtl/$m.v
    vvp -n tb/build/tb_$m.vvp >> log/rtl/unit.log
done
grep -E '^tb_|^[A-Z]{3}-[0-9]|^  (PASS|FAIL)$|\[FAIL\]|TESTS PASS|FAILED|TIMEOUT' log/rtl/unit.log
[ "$(grep -c 'TESTS PASS' log/rtl/unit.log)" -eq 5 ]
