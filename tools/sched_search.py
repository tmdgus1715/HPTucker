#!/usr/bin/env python3
import re
import sys
from collections import defaultdict

import numpy as np

PAT = re.compile(r"mode=(\d+) \[(\w+)\].*pred L_G=([0-9.]+)s.*L_C=([0-9.]+)s.*cpu_blocks=(\d+)/(\d+).*"
                 r"search: greedy=([0-9.]+)s lb=([0-9.]+)s nodes=(\d+) steps=(\d+) conv=(\d) ([0-9.]+)ms")
NAME = re.compile(r"(?:.*/)?[^_/]+_(.+)_r(\d+)_rep(\d+)\.(?:out|log)$")
DELTA_T = 1e-3

runs = defaultdict(list)
for path in sys.argv[1:]:
    ds, rank, _ = NAME.match(path).groups()
    with open(path, errors="replace") as f:
        for line in f:
            if "AssignCPUBlocksDynamic] mode=" not in line:
                continue
            m = PAT.search(line)
            if not m:
                continue
            _, _, lg, lc, _, nb, gr, lb, nodes, _, conv, ms = m.groups()
            pred, lb = max(float(lg), float(lc)), float(lb)
            runs[(ds, int(rank))].append(dict(blocks=int(nb), pred=pred, lb=lb, nodes=int(nodes), conv=int(conv),
                                              ms=float(ms), gap=DELTA_T if int(conv) else (pred - lb) / lb))

print("tensor\tJ_n\tblocks\tassignments\tproven\tsearch_ms_mean\tsearch_ms_max\tnodes_max\tgap_mean_%\tgap_max_%\t"
      "search_time/expected_time_max_%")
tot = 0
for (ds, rank), s in sorted(runs.items()):
    ms = np.array([r["ms"] for r in s]); gap = np.array([r["gap"] for r in s])
    frac = max(r["ms"] / 1e3 / r["pred"] for r in s)
    tot += len(s)
    print(f"{ds}\t{rank}\t{s[0]['blocks']}\t{len(s)}\t{sum(r['conv'] for r in s)}\t{ms.mean():.3f}\t{ms.max():.2f}\t"
          f"{max(r['nodes'] for r in s)}\t{100 * gap.mean():.3f}\t{100 * gap.max():.3f}\t{100 * frac:.3f}")
print(f"# {tot} assignments")
