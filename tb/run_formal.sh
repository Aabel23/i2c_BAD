#!/usr/bin/env bash
# Formal check with SymbiYosys (tb/formal/i2c_master_top.sby): proves properties F1..F5
# of rtl/i2c_master_top.v for every input sequence, then finds a trace to each
# error result (ARB_LOST, TIMEOUT, BUS_STUCK, REC_DONE) so F4/F5 are not vacuous.
#   tb/run_formal.sh     (logs: log/rtl/formal_prove.log, log/rtl/formal_cover.log)
set -euo pipefail
cd "$(dirname "$0")/formal"
source ~/eda/setup.sh
mkdir -p ../build ../../log/rtl
for t in prove cover; do
    sby -f -d ../build/formal_$t i2c_master_top.sby $t > /dev/null 2>&1 || true
    cp ../build/formal_$t/logfile.txt ../../log/rtl/formal_$t.log
    grep -E 'Reached cover|Unreached|DONE \(' ../../log/rtl/formal_$t.log | sed 's/^SBY [0-9:]* //'
done
grep -q 'DONE (PASS' ../../log/rtl/formal_prove.log && grep -q 'DONE (PASS' ../../log/rtl/formal_cover.log
