#!/usr/bin/env bash
# Seeded-bug check: copy the RTL, plant one bug, rerun the integration testbench, list the tests
# that fail. A testbench that misses a planted bug has a hole. Passes only when
# every bug is caught.   tb/run_mutants.sh   (log: log/rtl/mutants.log)
set -euo pipefail
cd "$(dirname "$0")"
source ~/eda/setup.sh
mkdir -p ../log/rtl
W=$(mktemp -d)
python3 - "$W" <<'PY'
import os, shutil, sys
w = sys.argv[1]
bugs = [
 ("M1 no arbitration check on a data bit", "i2c_bit_engine.v",
  "end else if (ck && wb && !sda) begin", "end else if (1'b0) begin"),
 ("M2 recovery gives up after 3 tries", "i2c_byte_ctrl.v",
  "end else if (n == 4'd8) begin", "end else if (n == 4'd2) begin"),
 ("M3 no STOP after a NACK", "i2c_byte_ctrl.v",
  "if (sto || (wr && be_rbit))", "if (sto)"),
 ("M4 TIMEOUT = 0 accepted", "i2c_apb_regs.v",
  "A_TOUT:  if (pwdata[TW-1:0] != {TW{1'b0}}) tout <= pwdata[TW-1:0];", "A_TOUT:  tout <= pwdata[TW-1:0];"),
 ("M5 no bound on holding the bus", "i2c_byte_ctrl.v",
  "end else if (own && hcnt >= tout) begin", "end else if (1'b0) begin"),
 ("M6 no START/STOP busy flag", "i2c_bus_mon.v",
  "if (scl && sda_d && !sda)            busy <= 1'b1;", "if (1'b0)                            busy <= 1'b1;"),
 ("M7 STOP samples SDA once, one tick in", "i2c_bit_engine.v",
  "if (sda) rbit <= 1'b1;", "if (cnt == thd) rbit <= sda;"),
 ("M8 W1C beats a new event", "i2c_apb_regs.v",
  "flags <= (flags & ~((wen && a == A_FLAGS) ? pwdata[7:0] : 8'd0)) | {ev_rej, ev};",
  "flags <= (flags | {ev_rej, ev}) & ~((wen && a == A_FLAGS) ? pwdata[7:0] : 8'd0);"),
 ("M9 no SDA check at a repeated START", "i2c_bit_engine.v",
  "if (!sda) begin            // released SDA reads 0: another master",
  "if (1'b0) begin            // released SDA reads 0: another master"),
]
for i, (name, f, old, new) in enumerate(bugs, 1):
    d = os.path.join(w, f"m{i}")
    shutil.copytree("../rtl", d)
    p = os.path.join(d, f)
    s = open(p).read()
    assert s.count(old) == 1, (name, old)
    open(p, "w").write(s.replace(old, new))
    open(os.path.join(d, "NAME"), "w").write(name)
PY
run() {
    d=$1
    iverilog -g2012 -Wno-timescale -s tb_i2c_master_top -o $d/sim.vvp \
        integration/tb_i2c_master_top.v common/model_apb_cpu.v common/model_i2c_target.v common/chk_i2c_timing.v $d/*.v 2>/dev/null
    timeout 300 vvp -n $d/sim.vvp > $d/sim.log 2>&1 || true
    fails=$(awk '/^TC-/{t=$1} /^  FAIL$/{printf "%s ", t}' $d/sim.log)
    last=$(grep -E 'ALL [0-9]+ TESTS PASS|FAILED|GLOBAL TIMEOUT' $d/sim.log | tail -1)
    printf "%-42s failing: %s| %s\n" "$(cat $d/NAME)" "${fails:-none }" "$last"
}
export -f run
ls -d $W/m* | xargs -P 3 -I{} bash -c 'run {}' | sort -V | tee ../log/rtl/mutants.log
rm -rf $W
! grep -q 'failing: none' ../log/rtl/mutants.log
