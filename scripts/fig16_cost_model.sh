#!/usr/bin/env bash
# Fig. 16 — Validation of the cost model

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig16_cost_model

B=$BLOCKS/fig16_cost_model/tf32/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 30 -b $B > results/fig16_cost_model/tf32_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig16_cost_model/tf32/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 30 -b $B > results/fig16_cost_model/tf32_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig16_cost_model/tf32/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 30 -b $B > results/fig16_cost_model/tf32_nell-2_r10_rep3.out 2>&1

B=$BLOCKS/fig16_cost_model/fp64/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig16_cost_model/fp64_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig16_cost_model/fp64/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig16_cost_model/fp64_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig16_cost_model/fp64/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig16_cost_model/fp64_nell-2_r10_rep3.out 2>&1

rm -rf "$BLOCKS/fig16_cost_model"

python3 tools/costmodel.py accuracy results/fig08_sota/tf32_*.out > results/fig16_cost_model/accuracy.txt
python3 tools/costmodel.py trend results/fig10_convergence/tf32_*.out results/fig16_cost_model/tf32_*.out > results/fig16_cost_model/trend_hptucker.txt
python3 tools/costmodel.py trend results/fig10_convergence/fp64_*.out results/fig16_cost_model/fp64_*.out > results/fig16_cost_model/trend_hptucker_fp64.txt
