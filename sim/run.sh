#!/usr/bin/env bash
# RTL simulation of the minimal core: ./sim/run.sh   (log: sim/sim.log)
set -e
cd "$(dirname "$0")"
source ~/eda/setup.sh
iverilog -g2012 -Wall -Wno-timescale -s tb_i2c_min -o tb_i2c_min.vvp ../tb/*.v ../rtl/*.v
vvp -n tb_i2c_min.vvp | tee sim.log
