#!/usr/bin/env python3
"""Overhead of the assignment search and the guaranteed gap (Fig. 14), from the HPTucker logs of Fig. 8.

Each device assignment of a mode prints one line
  [Scheduler::AssignCPUBlocksDynamic] mode=k [prior|measured] ... pred L_G=..s ... L_C=..s ... cpu_blocks=a/b ...
      search: greedy=..s lb=..s nodes=N steps=S conv=0|1 T ms
(expected time of the returned assignment = max(L_G, L_C), lower bound lb, number of searched nodes, whether the
search proved U - L <= Delta_T, search time; the time resolution of the log is 0.01 ms).
The guaranteed gap of one assignment is Delta_T if the search proved it, and (expected time - lb) / lb if it stopped
at the node limit (the lower bound raised during the search is not logged, so the actual gap is not larger).

  sched_search.py results/fig08_sota/tf32_*.out     -> one line per (tensor, J_n)
"""
import re
import sys
from collections import defaultdict

import numpy as np

PAT = re.compile(r"mode=(\d+) \[(\w+)\].*pred L_G=([0-9.]+)s.*L_C=([0-9.]+)s.*cpu_blocks=(\d+)/(\d+).*"
                 r"search: greedy=([0-9.]+)s lb=([0-9.]+)s nodes=(\d+) steps=(\d+) conv=(\d) ([0-9.]+)ms")
NAME = re.compile(r"(?:.*/)?[^_/]+_(.+)_r(\d+)_rep(\d+)\.(?:out|log)$")
DELTA_T = 1e-3          # 0.1% of U (default of HPTucker)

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
