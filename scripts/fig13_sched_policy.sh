#!/usr/bin/env bash
# Fig. 13 — Time per iteration under different CPU-GPU assignment policies

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig13_sched_policy

B=$BLOCKS/fig13_sched_policy/knap/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/knap/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B > results/fig13_sched_policy/knap_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig13_sched_policy/gpuonly/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/gpuonly/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B -c 0 > results/fig13_sched_policy/gpuonly_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig13_sched_policy/fix10/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix10/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.10 > results/fig13_sched_policy/fix10_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig13_sched_policy/fix25/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix25/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.25 > results/fig13_sched_policy/fix25_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig13_sched_policy/fix50/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix50/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.50 > results/fig13_sched_policy/fix50_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig13_sched_policy/fix75/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/fix75/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 0.75 > results/fig13_sched_policy/fix75_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig13_sched_policy/cpuonly/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig13_sched_policy/cpuonly/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 10 -b $B --cpu-fraction 1.0 > results/fig13_sched_policy/cpuonly_chicago-crime-geo_r10_rep3.out 2>&1

rm -rf "$BLOCKS/fig13_sched_policy"
