#!/usr/bin/env python3
"""Buffer trees for high-fanout nets of the Yosys netlist (synth/run.sh).

Yosys/ABC never buffers a net that comes straight from a port, so presetn drives
every flop reset on its own. Each net with more than MAX_FO loads (pclk excepted:
the clock tree belongs to CTS) gets a tree of BUF cells with at most MAX_FO loads
per buffer, built bottom up like a clock or reset tree.
Usage: fanout_tree.py in.v out.v
"""
import re, sys

MAX_FO = 10                       # max_fanout of i2c_min.sdc
BUF = "sky130_fd_sc_hd__buf_4"
OUT_PINS = {"X", "Y", "Q", "Q_N", "HI", "LO"}
SKIP = {"pclk"}

src = open(sys.argv[1]).read()
inst_re = re.compile(r"^(\s*)(sky130_fd_sc_hd__\w+)\s+(\S+)\s*\((.*?)\);\n", re.S | re.M)
pin_re = re.compile(r"\.(\w+)\(([^()]*)\)")

insts = []                        # [cell, name, [[pin, net], ...]]
for m in inst_re.finditer(src):
    insts.append([m.group(2), m.group(3), [[p, n.strip()] for p, n in pin_re.findall(m.group(4))]])

loads = {}                        # net -> [(instance index, pin index)]
for i, (_, _, pins) in enumerate(insts):
    for j, (p, n) in enumerate(pins):
        if p not in OUT_PINS and n:
            loads.setdefault(n, []).append((i, j))

new_insts, new_wires, report = [], [], []
for net, ld in sorted(loads.items()):
    if net in SKIP or len(ld) <= MAX_FO:
        continue
    report.append(f"{net}: {len(ld)} loads")
    level, cur = 0, ld            # cur: load pins still on the original net
    while len(cur) > MAX_FO:
        level += 1
        nxt = []
        ngrp = -(-len(cur) // MAX_FO)                 # groups of even size
        for g in range(ngrp):
            base = re.sub(r"\W+", "_", net).strip("_")
            wire = f"{base}_ft{level}_{g}"
            name = f"{base}_ftbuf{level}_{g}"
            for i, j in cur[g * len(cur) // ngrp:(g + 1) * len(cur) // ngrp]:
                if i < len(insts):
                    insts[i][2][j][1] = wire
                else:
                    new_insts[i - len(insts)][2][j][1] = wire
            new_wires.append(wire)
            new_insts.append([BUF, name, [["A", net], ["X", wire]]])
            nxt.append((len(insts) + len(new_insts) - 1, 0))
        cur = nxt
    report.append(f"  {level} levels")

def esc(n):
    # an escaped identifier (\name) ends at whitespace, so it needs one before ")"
    return n + " " if n.startswith("\\") and not n.endswith("]") else n

def fmt(cell, name, pins):
    body = ",\n".join(f"    .{p}({esc(n)})" for p, n in pins)
    return f"  {cell} {name} (\n{body}\n  );\n"

head = src[:inst_re.search(src).start()]
tail = src[src.rindex("endmodule"):]
wires = "".join(f"  wire {w};\n" for w in new_wires)
body = "".join(fmt(*x) for x in insts + new_insts)
# keep the assign statements of the original netlist (port ties, aliases)
assigns = "".join(re.findall(r"^\s*assign .*?;\n", src, re.M))
open(sys.argv[2], "w").write(head + wires + body + assigns + tail)
print("\n".join(report) if report else "no net over the fanout limit")
print(f"fanout tree buffers: {len(new_insts)}")
