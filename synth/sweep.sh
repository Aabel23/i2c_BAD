#!/usr/bin/env bash
# Sensitivity of the STA result to the assumed numbers in i2c_min.sdc: ./synth/sweep.sh
# Each row changes one value of the SDC, reruns STA at the three corners and prints
# the worst setup and hold slack. Table: synth/reports/sweep.txt
set -e
cd "$(dirname "$0")"
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
# name | sed expression applied to i2c_min.sdc
rows=(
  "nominal|"
  "I/O 20% (4 ns)|s/-max 6.000/-max 4.000/"
  "I/O 40% (8 ns)|s/-max 6.000/-max 8.000/"
  "I/O 45% (9 ns)|s/-max 6.000/-max 9.000/"
  "setup uncertainty 0.5 ns|s/-setup 0.250/-setup 0.500/"
  "setup uncertainty 1.0 ns|s/-setup 0.250/-setup 1.000/"
  "hold uncertainty 0.25 ns|s/-hold  0.200/-hold  0.250/"
  "min input delay 0|s/-min 0.200/-min 0.000/"
  "derate 10%|s/-early 0.95/-early 0.90/;s/-late  1.05/-late  1.10/"
)
printf "%-26s %-22s %-22s %-22s\n" "case" "tt setup / hold" "ss setup / hold" "ff setup / hold" | tee reports/sweep.txt
for r in "${rows[@]}"; do
    name=${r%%|*}; expr=${r#*|}
    tag=$(echo "$name" | tr -c 'a-zA-Z0-9' '_')
    sed "$expr" i2c_min.sdc > $W/$tag.sdc
    res=$(SDC=$W/$tag.sdc OUT=$W/$tag ./sta.sh | awk '{printf "%7s / %-12s", $3, $6}')
    printf "%-26s %s\n" "$name" "$res" | tee -a reports/sweep.txt
done
