#!/usr/bin/env bash
# Fig. 12 — Effect of c on tensor core coverage, execution time, and fit on N1

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig12_tc_coverage

B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 1 > results/fig12_tc_coverage/c0_nell-1_r30_rep3.out 2>&1

B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 5 > results/fig12_tc_coverage/c0.5_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 5 > results/fig12_tc_coverage/c0.5_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 5 > results/fig12_tc_coverage/c0.5_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 10 > results/fig12_tc_coverage/c0.5_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 10 > results/fig12_tc_coverage/c0.5_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 10 > results/fig12_tc_coverage/c0.5_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 15 > results/fig12_tc_coverage/c0.5_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 15 > results/fig12_tc_coverage/c0.5_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c0.5/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 15 > results/fig12_tc_coverage/c0.5_nell-1_r30_rep3.out 2>&1

B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 10 > results/fig12_tc_coverage/c1_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 10 > results/fig12_tc_coverage/c1_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 10 > results/fig12_tc_coverage/c1_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 20 > results/fig12_tc_coverage/c1_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 20 > results/fig12_tc_coverage/c1_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 20 > results/fig12_tc_coverage/c1_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 30 > results/fig12_tc_coverage/c1_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 30 > results/fig12_tc_coverage/c1_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 30 > results/fig12_tc_coverage/c1_nell-1_r30_rep3.out 2>&1

B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c1.5/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 > results/fig12_tc_coverage/c1.5_nell-1_r30_rep3.out 2>&1

B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 20 > results/fig12_tc_coverage/c2_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 20 > results/fig12_tc_coverage/c2_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 20 > results/fig12_tc_coverage/c2_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 40 > results/fig12_tc_coverage/c2_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 40 > results/fig12_tc_coverage/c2_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 40 > results/fig12_tc_coverage/c2_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 60 > results/fig12_tc_coverage/c2_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 60 > results/fig12_tc_coverage/c2_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c2/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 60 > results/fig12_tc_coverage/c2_nell-1_r30_rep3.out 2>&1

B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 30 > results/fig12_tc_coverage/c3_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 30 > results/fig12_tc_coverage/c3_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 30 > results/fig12_tc_coverage/c3_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 60 > results/fig12_tc_coverage/c3_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 60 > results/fig12_tc_coverage/c3_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 60 > results/fig12_tc_coverage/c3_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 90 > results/fig12_tc_coverage/c3_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 90 > results/fig12_tc_coverage/c3_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c3/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 90 > results/fig12_tc_coverage/c3_nell-1_r30_rep3.out 2>&1

B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 40 > results/fig12_tc_coverage/c4_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 40 > results/fig12_tc_coverage/c4_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --tc-min-row 40 > results/fig12_tc_coverage/c4_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 80 > results/fig12_tc_coverage/c4_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 80 > results/fig12_tc_coverage/c4_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --tc-min-row 80 > results/fig12_tc_coverage/c4_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 120 > results/fig12_tc_coverage/c4_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 120 > results/fig12_tc_coverage/c4_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/c4/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --tc-min-row 120 > results/fig12_tc_coverage/c4_nell-1_r30_rep3.out 2>&1

B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig12_tc_coverage/fp64/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B -c 0 --fp64 > results/fig12_tc_coverage/fp64_nell-1_r30_rep3.out 2>&1

rm -rf "$BLOCKS/fig12_tc_coverage"
