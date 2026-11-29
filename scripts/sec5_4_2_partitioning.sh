#!/usr/bin/env bash
# Section 5.4.2 — First iteration on AR with 12 to 384 blocks (GPU only, buffered I/O, synchronous I/O)

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/sec5_4_2_partitioning

B=$BLOCKS/sec5_4_2_partitioning/b12/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 3,2,2 --sync-io > results/sec5_4_2_partitioning/b12_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b24/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,2,2 --sync-io > results/sec5_4_2_partitioning/b24_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b48/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,4,2 --sync-io > results/sec5_4_2_partitioning/b48_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b96/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,4,4 --sync-io > results/sec5_4_2_partitioning/b96_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b192/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 12,4,4 --sync-io > results/sec5_4_2_partitioning/b192_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b384/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 12,8,4 --sync-io > results/sec5_4_2_partitioning/b384_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b12/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 3,2,2 --sync-io > results/sec5_4_2_partitioning/b12_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b24/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,2,2 --sync-io > results/sec5_4_2_partitioning/b24_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b48/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,4,2 --sync-io > results/sec5_4_2_partitioning/b48_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b96/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,4,4 --sync-io > results/sec5_4_2_partitioning/b96_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b192/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 12,4,4 --sync-io > results/sec5_4_2_partitioning/b192_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b384/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 12,8,4 --sync-io > results/sec5_4_2_partitioning/b384_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b12/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 3,2,2 --sync-io > results/sec5_4_2_partitioning/b12_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b24/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,2,2 --sync-io > results/sec5_4_2_partitioning/b24_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b48/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,4,2 --sync-io > results/sec5_4_2_partitioning/b48_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b96/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 6,4,4 --sync-io > results/sec5_4_2_partitioning/b96_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b192/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 12,4,4 --sync-io > results/sec5_4_2_partitioning/b192_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/sec5_4_2_partitioning/b384/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 1 -b $B -c 0 -P 12,8,4 --sync-io > results/sec5_4_2_partitioning/b384_amazon-reviews_r10_rep3.out 2>&1

rm -rf "$BLOCKS/sec5_4_2_partitioning"
