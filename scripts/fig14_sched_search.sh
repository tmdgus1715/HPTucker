#!/usr/bin/env bash
# Fig. 14 — Overhead of the assignment search and the guaranteed gap relative to the model optimum

set -u
cd "$(dirname "$0")/.."
mkdir -p results/fig14_sched_search
python3 tools/sched_search.py results/fig08_sota/tf32_*.out > results/fig14_sched_search/summary.tsv
