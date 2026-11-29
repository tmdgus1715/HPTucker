#!/usr/bin/env python3
"""Validation of the cost model (Fig. 16), from HPTucker logs.

For every mode update, the log has
  [Scheduler::AssignCPUBlocksDynamic] mode=k [prior|measured] ... pred L_G=..s (...) L_C=..s ...
  - Cost model: pred L_G=..s L_C=..s | wall GPU=..s CPU=..s | ...
The predicted time of the update is max(L_G, L_C) and the measured time is max(GPU wall, CPU wall).

  costmodel.py accuracy results/fig08_sota/tf32_*.out
      (a) predicted / measured time of each mode update, iteration 1 vs. iterations 2-3: median relative error and
          the share of updates within +-20%
  costmodel.py trend results/fig10_convergence/tf32_*.out
  costmodel.py trend results/fig10_convergence/fp64_*.out
      (b) error of each iteration, sum |pred - meas| / sum meas over all the mode updates of the given runs,
          and the same over iterations 5-10, 11-20, 21-30
"""
import re
import sys
from collections import defaultdict

F = r"([-+0-9.eE]+)"
RE_ASSIGN = re.compile(r"AssignCPUBlocksDynamic\] mode=(\d+) \[(\w+)\]")
RE_COST = re.compile(r"Cost model: pred L_G=" + F + r"s L_C=" + F + r"s \| wall GPU=" + F + r"s CPU=" + F + r"s")
RE_ITER = re.compile(r"^iter(\d+) :")


def updates(path):
    """-> [(iteration, predicted s, measured s)] for every mode update of one run."""
    out, it, pending = [], 1, False
    with open(path, errors="replace") as f:
        for line in f:
            if RE_ASSIGN.search(line):
                pending = True          # the first mode is printed once more at initialization; the last line counts
                continue
            x = RE_COST.search(line)
            if x and pending:
                lg, lc, wg, wc = map(float, x.groups())
                out.append((it, max(lg, lc), max(wg, wc)))
                pending = False
                continue
            x = RE_ITER.match(line)
            if x:
                it = int(x.group(1)) + 1
    return out


def main():
    kind, paths = sys.argv[1], sys.argv[2:]
    rows = [u for p in paths for u in updates(p)]
    if kind == "accuracy":
        import numpy as np
        print(f"{len(rows)} mode updates")
        for lab, sel in (("iteration 1", lambda i: i == 1), ("iteration 2", lambda i: i == 2),
                         ("iteration 3", lambda i: i == 3), ("iterations 2-3", lambda i: i in (2, 3))):
            r = np.array([abs(p - m) / m for i, p, m in rows if sel(i)])
            print(f"{lab:15s} n={r.size:4d}  median relative error {100 * np.median(r):5.1f}%  "
                  f"within +-20%: {100 * np.mean([0.8 <= p / m <= 1.2 for i, p, m in rows if sel(i)]):5.1f}%")
    elif kind == "trend":
        num, den = defaultdict(float), defaultdict(float)
        for i, p, m in rows:
            num[i] += abs(p - m); den[i] += m
        for i in sorted(num):
            print(f"iteration {i:2d}  error {100 * num[i] / den[i]:6.2f}%")
        for lo, hi in ((5, 10), (11, 20), (21, 30)):
            ks = [k for k in num if lo <= k <= hi]
            if ks:
                print(f"iterations {lo}-{hi}  error {100 * sum(num[k] for k in ks) / sum(den[k] for k in ks):.2f}%")
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main()
