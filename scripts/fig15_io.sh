#!/usr/bin/env bash
# Fig. 15 — Effect of (a) zero-copy access, (b) asynchronous I/O, and (c) the host memory limit on AR

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig15_io

B=$BLOCKS/fig15_io/zc_auto/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_flickr-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_flickr-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_flickr-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_flickr-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc_auto/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B --profile -D > results/fig15_io/zc_auto_flickr-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/nozc_auto/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B --no-zero-copy --profile -D > results/fig15_io/nozc_auto_flickr-3d_r10_rep3.out 2>&1

B=$BLOCKS/fig15_io/zc/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -P 1,4,1 -D > results/fig15_io/zc_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -P 1,4,1 -D > results/fig15_io/zc_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -P 1,4,1 -D > results/fig15_io/zc_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -P 1,1,4 -D > results/fig15_io/zc_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -P 1,1,4 -D > results/fig15_io/zc_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -P 1,1,4 -D > results/fig15_io/zc_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -P 2,1,3 -D > results/fig15_io/zc_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -P 2,1,3 -D > results/fig15_io/zc_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -P 2,1,3 -D > results/fig15_io/zc_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -P 3,2,2 -D > results/fig15_io/zc_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -P 3,2,2 -D > results/fig15_io/zc_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -P 3,2,2 -D > results/fig15_io/zc_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/zc/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -P 1,4,1 -D > results/fig15_io/zc_flickr-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/zc/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -P 1,4,1 -D > results/fig15_io/zc_flickr-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/zc/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -P 1,4,1 -D > results/fig15_io/zc_flickr-3d_r10_rep3.out 2>&1

B=$BLOCKS/fig15_io/sync_direct/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_flickr-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_flickr-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/sync_direct/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -D --sync-io > results/fig15_io/sync_direct_flickr-3d_r10_rep3.out 2>&1

B=$BLOCKS/fig15_io/async_direct/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/async_direct/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/async_direct/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/async_direct/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/async_direct/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/async_direct/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/async_direct/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/async_direct/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/async_direct/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/async_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/async_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/async_direct/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig15_io/async_direct/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_flickr-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig15_io/async_direct/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_flickr-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig15_io/async_direct/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B -D > results/fig15_io/async_direct_flickr-3d_r10_rep3.out 2>&1

B=$BLOCKS/fig15_io/m64_b12_w4/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 64 results/fig15_io/m64_b12_w4_amazon-reviews_r10_rep1.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --host-mem 64
B=$BLOCKS/fig15_io/m32_b48_w4/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 32 results/fig15_io/m32_b48_w4_amazon-reviews_r10_rep1.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --host-mem 32
B=$BLOCKS/fig15_io/m16_b96_w2/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 16 results/fig15_io/m16_b96_w2_amazon-reviews_r10_rep1.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 2 -D --host-mem 16
B=$BLOCKS/fig15_io/m8_b384_w1/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 8 results/fig15_io/m8_b384_w1_amazon-reviews_r10_rep1.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 1 -D --host-mem 8
B=$BLOCKS/fig15_io/m6_b768_w1/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 6 results/fig15_io/m6_b768_w1_amazon-reviews_r10_rep1.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 1 -D --host-mem 6
B=$BLOCKS/fig15_io/m64_b12_w4/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 64 results/fig15_io/m64_b12_w4_amazon-reviews_r10_rep2.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --host-mem 64
B=$BLOCKS/fig15_io/m32_b48_w4/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 32 results/fig15_io/m32_b48_w4_amazon-reviews_r10_rep2.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --host-mem 32
B=$BLOCKS/fig15_io/m16_b96_w2/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 16 results/fig15_io/m16_b96_w2_amazon-reviews_r10_rep2.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 2 -D --host-mem 16
B=$BLOCKS/fig15_io/m8_b384_w1/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 8 results/fig15_io/m8_b384_w1_amazon-reviews_r10_rep2.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 1 -D --host-mem 8
B=$BLOCKS/fig15_io/m6_b768_w1/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 6 results/fig15_io/m6_b768_w1_amazon-reviews_r10_rep2.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 1 -D --host-mem 6
B=$BLOCKS/fig15_io/m64_b12_w4/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 64 results/fig15_io/m64_b12_w4_amazon-reviews_r10_rep3.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --host-mem 64
B=$BLOCKS/fig15_io/m32_b48_w4/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 32 results/fig15_io/m32_b48_w4_amazon-reviews_r10_rep3.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -D --host-mem 32
B=$BLOCKS/fig15_io/m16_b96_w2/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 16 results/fig15_io/m16_b96_w2_amazon-reviews_r10_rep3.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 2 -D --host-mem 16
B=$BLOCKS/fig15_io/m8_b384_w1/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 8 results/fig15_io/m8_b384_w1_amazon-reviews_r10_rep3.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 1 -D --host-mem 8
B=$BLOCKS/fig15_io/m6_b768_w1/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
./tools/memlimit_run.sh 6 results/fig15_io/m6_b768_w1_amazon-reviews_r10_rep3.out /usr/bin/time -v timeout -k 60 12000 stdbuf -oL ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B -w 1 -D --host-mem 6

rm -rf "$BLOCKS/fig15_io"
