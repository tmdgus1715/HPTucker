#!/usr/bin/env bash
# Fig. 17 — Ablation study on four real-world tensors

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig17_ablation

B=$BLOCKS/fig17_ablation/full_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_chicago-crime-comm_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_chicago-crime-comm_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_chicago-crime-comm_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/full_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D > results/fig17_ablation/full_direct_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig17_ablation/notc_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_chicago-crime-comm_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_chicago-crime-comm_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_chicago-crime-comm_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/notc_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --fp64 > results/fig17_ablation/notc_direct_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig17_ablation/koff_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_chicago-crime-comm_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_chicago-crime-comm_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_chicago-crime-comm_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --nnz-only > results/fig17_ablation/koff_direct_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig17_ablation/sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_chicago-crime-comm_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_chicago-crime-comm_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_chicago-crime-comm_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/sync_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B -D --sync-io > results/fig17_ablation/sync_direct_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig17_ablation/fix50_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_chicago-crime-comm_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_chicago-crime-comm_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_chicago-crime-comm_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/fix50_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D > results/fig17_ablation/fix50_direct_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_chicago-crime-comm_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_chicago-crime-comm_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_chicago-crime-comm_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig17_ablation/koff_fix50_sync_direct/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B --cpu-fraction 0.50 -D --sync-io --nnz-only > results/fig17_ablation/koff_fix50_sync_direct_chicago-crime-geo_r10_rep3.out 2>&1

rm -rf "$BLOCKS/fig17_ablation"
