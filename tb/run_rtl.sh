#!/usr/bin/env bash
# RTL check: Verilator lint, then the self-checking testbench TC-01..TC-22 with the
# functional-coverage monitor (tb/cov_monitor.v) watching both cores.
# Passes only with a clean lint, "ALL 22 TESTS PASS" and 62 / 62 coverage items.
#   tb/run_rtl.sh        (logs: log/rtl/lint.log, log/rtl/rtl.log)
set -euo pipefail
cd "$(dirname "$0")/.."
source ~/eda/setup.sh
mkdir -p tb/build log/rtl
RTL=$(sed 's|^|rtl/|' rtl/filelist.f)
TB="tb/tb_i2c_min.v tb/apb_bfm.v tb/i2c_target_model.v tb/i2c_protocol_checker.v"

(cd rtl && verilator --lint-only -Wall -f filelist.f --top-module i2c_master_top) > log/rtl/lint.log 2>&1 \
    || { cat log/rtl/lint.log; echo "LINT FAILED"; exit 1; }
echo "lint: clean (verilator -Wall)"

iverilog -g2012 -Wall -Wno-timescale -s tb_i2c_min -s cov_monitor -o tb/build/rtl.vvp \
    $TB tb/cov_monitor.v $RTL
vvp -n tb/build/rtl.vvp > log/rtl/rtl.log
grep -E '^TC-|^  (PASS|FAIL)$|\[FAIL\]|violations|TESTS PASS|FAILED|NOT HIT|items hit' log/rtl/rtl.log
grep -q 'ALL 22 TESTS PASS' log/rtl/rtl.log && grep -q 'items hit: 62 / 62' log/rtl/rtl.log
