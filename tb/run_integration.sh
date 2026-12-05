#!/usr/bin/env bash
# Integration check: Verilator lint, then the self-checking testbench TC-01..TC-22 on the
# whole core, with the functional-coverage monitor (tb/integration/cov_i2c_master_top.v)
# watching both cores. Passes only with a clean lint, "ALL 22 TESTS PASS" and 62 / 62
# coverage items.
#   tb/run_integration.sh   (logs: log/rtl/lint.log, log/rtl/integration.log)
set -euo pipefail
cd "$(dirname "$0")/.."
source ~/eda/setup.sh
mkdir -p tb/build log/rtl
RTL=$(sed 's|^|rtl/|' rtl/filelist.f)
TB="tb/integration/tb_i2c_master_top.v tb/common/model_apb_cpu.v tb/common/model_i2c_target.v tb/common/chk_i2c_timing.v"

(cd rtl && verilator --lint-only -Wall -f filelist.f --top-module i2c_master_top) > log/rtl/lint.log 2>&1 \
    || { cat log/rtl/lint.log; echo "LINT FAILED"; exit 1; }
echo "lint: clean (verilator -Wall)"

iverilog -g2012 -Wall -Wno-timescale -s tb_i2c_master_top -s cov_i2c_master_top -o tb/build/integration.vvp \
    $TB tb/integration/cov_i2c_master_top.v $RTL
vvp -n tb/build/integration.vvp > log/rtl/integration.log
grep -E '^TC-|^  (PASS|FAIL)$|\[FAIL\]|violations|TESTS PASS|FAILED|NOT HIT|items hit' log/rtl/integration.log
grep -q 'ALL 22 TESTS PASS' log/rtl/integration.log && grep -q 'items hit: 62 / 62' log/rtl/integration.log
