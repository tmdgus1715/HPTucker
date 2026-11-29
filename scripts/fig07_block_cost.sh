#!/usr/bin/env bash
# Fig. 7 — CPU-to-GPU processing time ratio of each tensor block

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig07_block_cost

B=$BLOCKS/fig07_block_cost/cpu64/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,16,1 --profile > results/fig07_block_cost/cpu64_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,16,1 --profile > results/fig07_block_cost/cpu64_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,16,1 --profile > results/fig07_block_cost/cpu64_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16 --profile > results/fig07_block_cost/cpu64_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16 --profile > results/fig07_block_cost/cpu64_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16 --profile > results/fig07_block_cost/cpu64_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 4,2,2 --profile > results/fig07_block_cost/cpu64_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 4,2,2 --profile > results/fig07_block_cost/cpu64_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 4,2,2 --profile > results/fig07_block_cost/cpu64_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16,1 --profile > results/fig07_block_cost/cpu64_enron_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16,1 --profile > results/fig07_block_cost/cpu64_enron_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16,1 --profile > results/fig07_block_cost/cpu64_enron_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16,1 --profile > results/fig07_block_cost/cpu64_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16,1 --profile > results/fig07_block_cost/cpu64_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/cpu64/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B --cpu-fraction 1.0 --pbc-mode atomic -P 1,1,16,1 --profile > results/fig07_block_cost/cpu64_nips_r10_rep3.out 2>&1

B=$BLOCKS/fig07_block_cost/gpu32/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,16,1 --profile > results/fig07_block_cost/gpu32_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,16,1 --profile > results/fig07_block_cost/gpu32_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,16,1 --profile > results/fig07_block_cost/gpu32_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16 --profile > results/fig07_block_cost/gpu32_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16 --profile > results/fig07_block_cost/gpu32_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16 --profile > results/fig07_block_cost/gpu32_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 4,2,2 --profile > results/fig07_block_cost/gpu32_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 4,2,2 --profile > results/fig07_block_cost/gpu32_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 4,2,2 --profile > results/fig07_block_cost/gpu32_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --profile > results/fig07_block_cost/gpu32_enron_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --profile > results/fig07_block_cost/gpu32_enron_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --profile > results/fig07_block_cost/gpu32_enron_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --profile > results/fig07_block_cost/gpu32_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --profile > results/fig07_block_cost/gpu32_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu32/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --profile > results/fig07_block_cost/gpu32_nips_r10_rep3.out 2>&1

B=$BLOCKS/fig07_block_cost/gpu64/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16 --fp64 --profile > results/fig07_block_cost/gpu64_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16 --fp64 --profile > results/fig07_block_cost/gpu64_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16 --fp64 --profile > results/fig07_block_cost/gpu64_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 4,2,2 --fp64 --profile > results/fig07_block_cost/gpu64_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 4,2,2 --fp64 --profile > results/fig07_block_cost/gpu64_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -t 1 -b $B -c 0 -P 4,2,2 --fp64 --profile > results/fig07_block_cost/gpu64_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_enron_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_enron_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_enron_r10_rep3.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig07_block_cost/gpu64/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 1 -t 1 -b $B -c 0 -P 1,1,16,1 --fp64 --profile > results/fig07_block_cost/gpu64_nips_r10_rep3.out 2>&1

rm -rf "$BLOCKS/fig07_block_cost"
