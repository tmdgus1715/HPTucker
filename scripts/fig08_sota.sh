#!/usr/bin/env bash
# Fig. 8 — Comparison with state-of-the-art methods on real-world tensors for Tucker ranks J_n = 10, 20, and 30

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig08_sota

B=$BLOCKS/fig08_sota/tf32/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/delicious-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 10 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_enron_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_enron_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_enron_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nips_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nips_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 10 -m 3 -b $B > results/fig08_sota/tf32_nips_r10_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r10_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r10_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r10_rep3.out 2>&1

B=$BLOCKS/fig08_sota/tf32/delicious-3d_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/delicious-3d_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/delicious-3d_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 20 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_enron_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_enron_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_enron_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nips_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nips_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 20 -m 3 -b $B > results/fig08_sota/tf32_nips_r20_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r20_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r20_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r20; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r20_rep3.out 2>&1

B=$BLOCKS/fig08_sota/tf32/delicious-3d_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/delicious-3d_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/delicious-3d_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_delicious-3d_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-1_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nell-1_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nell-2_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nell-2_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/amazon-reviews_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_amazon-reviews_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/flickr-3d_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 30 -m 3 -b $B > results/fig08_sota/tf32_flickr-3d_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-comm_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-comm_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_enron_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_enron_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/enron_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_enron_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nips_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nips_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/nips_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 30 -m 3 -b $B > results/fig08_sota/tf32_nips_r30_rep3.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r30_rep1.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r30_rep2.out 2>&1
B=$BLOCKS/fig08_sota/tf32/chicago-crime-geo_r30; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -m 3 -b $B > results/fig08_sota/tf32_chicago-crime-geo_r30_rep3.out 2>&1

PARTI_DEV="${PARTI_DEV:-$(./baselines/ParTI-detect-devices 2>&1 | awk '/CUDA:/{print $1; exit}')}"
mkdir -p out/parti_dims

S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 10 96 > results/fig08_sota/ptucker_delicious-3d_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 10 96 > results/fig08_sota/ptucker_delicious-3d_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 10 96 > results/fig08_sota/ptucker_delicious-3d_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 10 96 > results/fig08_sota/ptucker_nell-1_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 10 96 > results/fig08_sota/ptucker_nell-1_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 10 96 > results/fig08_sota/ptucker_nell-1_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 10 96 > results/fig08_sota/ptucker_nell-2_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 10 96 > results/fig08_sota/ptucker_nell-2_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 10 96 > results/fig08_sota/ptucker_nell-2_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 10 96 > results/fig08_sota/ptucker_amazon-reviews_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 10 96 > results/fig08_sota/ptucker_amazon-reviews_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 10 96 > results/fig08_sota/ptucker_amazon-reviews_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 10 96 > results/fig08_sota/ptucker_flickr-3d_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 10 96 > results/fig08_sota/ptucker_flickr-3d_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 10 96 > results/fig08_sota/ptucker_flickr-3d_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 10 96 > results/fig08_sota/ptucker_chicago-crime-comm_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 10 96 > results/fig08_sota/ptucker_chicago-crime-comm_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 10 96 > results/fig08_sota/ptucker_chicago-crime-comm_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 10 96 > results/fig08_sota/ptucker_enron_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 10 96 > results/fig08_sota/ptucker_enron_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 10 96 > results/fig08_sota/ptucker_enron_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 10 96 > results/fig08_sota/ptucker_nips_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 10 96 > results/fig08_sota/ptucker_nips_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 10 96 > results/fig08_sota/ptucker_nips_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 10 96 > results/fig08_sota/ptucker_chicago-crime-geo_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 10 96 > results/fig08_sota/ptucker_chicago-crime-geo_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 10 96 > results/fig08_sota/ptucker_chicago-crime-geo_r10_rep3.out 2>&1
rm -rf "$S"

S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 10:10:10:10:10 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*

S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 10 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF

S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_delicious-3d_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_delicious-3d_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_delicious-3d_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_nell-1_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_nell-1_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_nell-1_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_nell-2_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_nell-2_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_nell-2_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_amazon-reviews_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_amazon-reviews_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_amazon-reviews_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_flickr-3d_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_flickr-3d_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 10 10 10 0.8 96 > results/fig08_sota/vest_flickr-3d_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_enron_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_enron_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_enron_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_nips_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_nips_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 10 10 10 10 0.8 96 > results/fig08_sota/vest_nips_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 10 10 10 10 10 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 10 10 10 10 10 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 10 10 10 10 10 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r10_rep3.out 2>&1
rm -rf "$S"

/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 10 1 > results/fig08_sota/gta_delicious-3d_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 10 1 > results/fig08_sota/gta_delicious-3d_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 10 1 > results/fig08_sota/gta_delicious-3d_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 10 1 > results/fig08_sota/gta_nell-1_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 10 1 > results/fig08_sota/gta_nell-1_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 10 1 > results/fig08_sota/gta_nell-1_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 10 1 > results/fig08_sota/gta_nell-2_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 10 1 > results/fig08_sota/gta_nell-2_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 10 1 > results/fig08_sota/gta_nell-2_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 10 1 > results/fig08_sota/gta_amazon-reviews_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 10 1 > results/fig08_sota/gta_amazon-reviews_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 10 1 > results/fig08_sota/gta_amazon-reviews_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 10 1 > results/fig08_sota/gta_flickr-3d_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 10 1 > results/fig08_sota/gta_flickr-3d_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 10 1 > results/fig08_sota/gta_flickr-3d_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 10 1 > results/fig08_sota/gta_chicago-crime-comm_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 10 1 > results/fig08_sota/gta_chicago-crime-comm_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 10 1 > results/fig08_sota/gta_chicago-crime-comm_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 10 1 > results/fig08_sota/gta_enron_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 10 1 > results/fig08_sota/gta_enron_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 10 1 > results/fig08_sota/gta_enron_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 10 1 > results/fig08_sota/gta_nips_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 10 1 > results/fig08_sota/gta_nips_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 10 1 > results/fig08_sota/gta_nips_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 10 1 > results/fig08_sota/gta_chicago-crime-geo_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 10 1 > results/fig08_sota/gta_chicago-crime-geo_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 10 1 > results/fig08_sota/gta_chicago-crime-geo_r10_rep3.out 2>&1

/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_delicious-3d_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_delicious-3d_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_delicious-3d_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_nell-1_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_nell-1_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_nell-1_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_nell-2_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_nell-2_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_nell-2_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_flickr-3d_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_flickr-3d_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 10 -g 1 > results/fig08_sota/gputucker_flickr-3d_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_enron_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_enron_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_enron_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_nips_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_nips_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 10 -g 1 > results/fig08_sota/gputucker_nips_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r10_rep3.out 2>&1

O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r10_rep3.out 2>&1
rm -rf "$O"

[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_delicious-3d_r10_rep1.out 2>&1
[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_delicious-3d_r10_rep2.out 2>&1
[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_delicious-3d_r10_rep3.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_nell-1_r10_rep1.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_nell-1_r10_rep2.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_nell-1_r10_rep3.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_nell-2_r10_rep1.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_nell-2_r10_rep2.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_nell-2_r10_rep3.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_amazon-reviews_r10_rep1.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_amazon-reviews_r10_rep2.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_amazon-reviews_r10_rep3.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_flickr-3d_r10_rep1.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_flickr-3d_r10_rep2.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 10 10 10 0 1 2" > results/fig08_sota/parti_flickr-3d_r10_rep3.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r10_rep1.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r10_rep2.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r10_rep3.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_enron_r10_rep1.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_enron_r10_rep2.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_enron_r10_rep3.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_nips_r10_rep1.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_nips_r10_rep2.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 10 10 10 10 0 1 2 3" > results/fig08_sota/parti_nips_r10_rep3.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 10 10 10 10 10 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r10_rep1.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 10 10 10 10 10 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r10_rep2.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 10 10 10 10 10 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r10_rep3.out 2>&1

S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 20 96 > results/fig08_sota/ptucker_delicious-3d_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 20 96 > results/fig08_sota/ptucker_delicious-3d_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 20 96 > results/fig08_sota/ptucker_delicious-3d_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 20 96 > results/fig08_sota/ptucker_nell-1_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 20 96 > results/fig08_sota/ptucker_nell-1_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 20 96 > results/fig08_sota/ptucker_nell-1_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 20 96 > results/fig08_sota/ptucker_nell-2_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 20 96 > results/fig08_sota/ptucker_nell-2_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 20 96 > results/fig08_sota/ptucker_nell-2_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 20 96 > results/fig08_sota/ptucker_amazon-reviews_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 20 96 > results/fig08_sota/ptucker_amazon-reviews_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 20 96 > results/fig08_sota/ptucker_amazon-reviews_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 20 96 > results/fig08_sota/ptucker_flickr-3d_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 20 96 > results/fig08_sota/ptucker_flickr-3d_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 20 96 > results/fig08_sota/ptucker_flickr-3d_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 20 96 > results/fig08_sota/ptucker_chicago-crime-comm_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 20 96 > results/fig08_sota/ptucker_chicago-crime-comm_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 20 96 > results/fig08_sota/ptucker_chicago-crime-comm_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 20 96 > results/fig08_sota/ptucker_enron_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 20 96 > results/fig08_sota/ptucker_enron_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 20 96 > results/fig08_sota/ptucker_enron_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 20 96 > results/fig08_sota/ptucker_nips_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 20 96 > results/fig08_sota/ptucker_nips_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 20 96 > results/fig08_sota/ptucker_nips_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 20 96 > results/fig08_sota/ptucker_chicago-crime-geo_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 20 96 > results/fig08_sota/ptucker_chicago-crime-geo_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 20 96 > results/fig08_sota/ptucker_chicago-crime-geo_r20_rep3.out 2>&1
rm -rf "$S"

S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 20:20:20:20:20 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*

S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r20_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r20_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 20 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r20_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF

S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_delicious-3d_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_delicious-3d_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_delicious-3d_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_nell-1_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_nell-1_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_nell-1_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_nell-2_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_nell-2_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_nell-2_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_amazon-reviews_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_amazon-reviews_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_amazon-reviews_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_flickr-3d_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_flickr-3d_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 20 20 20 0.8 96 > results/fig08_sota/vest_flickr-3d_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_enron_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_enron_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_enron_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_nips_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_nips_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 20 20 20 20 0.8 96 > results/fig08_sota/vest_nips_r20_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 20 20 20 20 20 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r20_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 20 20 20 20 20 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r20_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 20 20 20 20 20 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r20_rep3.out 2>&1
rm -rf "$S"

/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 20 1 > results/fig08_sota/gta_delicious-3d_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 20 1 > results/fig08_sota/gta_delicious-3d_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 20 1 > results/fig08_sota/gta_delicious-3d_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 20 1 > results/fig08_sota/gta_nell-1_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 20 1 > results/fig08_sota/gta_nell-1_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 20 1 > results/fig08_sota/gta_nell-1_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 20 1 > results/fig08_sota/gta_nell-2_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 20 1 > results/fig08_sota/gta_nell-2_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 20 1 > results/fig08_sota/gta_nell-2_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 20 1 > results/fig08_sota/gta_amazon-reviews_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 20 1 > results/fig08_sota/gta_amazon-reviews_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 20 1 > results/fig08_sota/gta_amazon-reviews_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 20 1 > results/fig08_sota/gta_flickr-3d_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 20 1 > results/fig08_sota/gta_flickr-3d_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 20 1 > results/fig08_sota/gta_flickr-3d_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 20 1 > results/fig08_sota/gta_chicago-crime-comm_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 20 1 > results/fig08_sota/gta_chicago-crime-comm_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 20 1 > results/fig08_sota/gta_chicago-crime-comm_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 20 1 > results/fig08_sota/gta_enron_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 20 1 > results/fig08_sota/gta_enron_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 20 1 > results/fig08_sota/gta_enron_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 20 1 > results/fig08_sota/gta_nips_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 20 1 > results/fig08_sota/gta_nips_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 20 1 > results/fig08_sota/gta_nips_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 20 1 > results/fig08_sota/gta_chicago-crime-geo_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 20 1 > results/fig08_sota/gta_chicago-crime-geo_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 20 1 > results/fig08_sota/gta_chicago-crime-geo_r20_rep3.out 2>&1

/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_delicious-3d_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_delicious-3d_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_delicious-3d_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_nell-1_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_nell-1_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_nell-1_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_nell-2_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_nell-2_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_nell-2_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_flickr-3d_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_flickr-3d_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 20 -g 1 > results/fig08_sota/gputucker_flickr-3d_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_enron_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_enron_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_enron_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_nips_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_nips_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 20 -g 1 > results/fig08_sota/gputucker_nips_r20_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r20_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r20_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r20_rep3.out 2>&1

O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r20_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r20_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r20_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 20 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r20_rep3.out 2>&1
rm -rf "$O"

[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_delicious-3d_r20_rep1.out 2>&1
[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_delicious-3d_r20_rep2.out 2>&1
[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_delicious-3d_r20_rep3.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_nell-1_r20_rep1.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_nell-1_r20_rep2.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_nell-1_r20_rep3.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_nell-2_r20_rep1.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_nell-2_r20_rep2.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_nell-2_r20_rep3.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_amazon-reviews_r20_rep1.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_amazon-reviews_r20_rep2.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_amazon-reviews_r20_rep3.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_flickr-3d_r20_rep1.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_flickr-3d_r20_rep2.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 20 20 20 0 1 2" > results/fig08_sota/parti_flickr-3d_r20_rep3.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r20_rep1.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r20_rep2.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r20_rep3.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_enron_r20_rep1.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_enron_r20_rep2.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_enron_r20_rep3.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_nips_r20_rep1.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_nips_r20_rep2.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 20 20 20 20 0 1 2 3" > results/fig08_sota/parti_nips_r20_rep3.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 20 20 20 20 20 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r20_rep1.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 20 20 20 20 20 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r20_rep2.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 20 20 20 20 20 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r20_rep3.out 2>&1

S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 30 96 > results/fig08_sota/ptucker_delicious-3d_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 30 96 > results/fig08_sota/ptucker_delicious-3d_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/delicious-3d.tns $S/ 3 30 96 > results/fig08_sota/ptucker_delicious-3d_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 30 96 > results/fig08_sota/ptucker_nell-1_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 30 96 > results/fig08_sota/ptucker_nell-1_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-1.tns $S/ 3 30 96 > results/fig08_sota/ptucker_nell-1_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 30 96 > results/fig08_sota/ptucker_nell-2_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 30 96 > results/fig08_sota/ptucker_nell-2_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nell-2.tns $S/ 3 30 96 > results/fig08_sota/ptucker_nell-2_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 30 96 > results/fig08_sota/ptucker_amazon-reviews_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 30 96 > results/fig08_sota/ptucker_amazon-reviews_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/amazon-reviews.tns $S/ 3 30 96 > results/fig08_sota/ptucker_amazon-reviews_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 30 96 > results/fig08_sota/ptucker_flickr-3d_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 30 96 > results/fig08_sota/ptucker_flickr-3d_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/flickr-3d.tns $S/ 3 30 96 > results/fig08_sota/ptucker_flickr-3d_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 30 96 > results/fig08_sota/ptucker_chicago-crime-comm_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 30 96 > results/fig08_sota/ptucker_chicago-crime-comm_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-comm.tns $S/ 4 30 96 > results/fig08_sota/ptucker_chicago-crime-comm_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 30 96 > results/fig08_sota/ptucker_enron_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 30 96 > results/fig08_sota/ptucker_enron_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/enron.tns $S/ 4 30 96 > results/fig08_sota/ptucker_enron_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 30 96 > results/fig08_sota/ptucker_nips_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 30 96 > results/fig08_sota/ptucker_nips_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/nips.tns $S/ 4 30 96 > results/fig08_sota/ptucker_nips_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 30 96 > results/fig08_sota/ptucker_chicago-crime-geo_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 30 96 > results/fig08_sota/ptucker_chicago-crime-geo_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/ptucker/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/P-Tucker-it3 $DATA/chicago-crime-geo.tns $S/ 5 30 96 > results/fig08_sota/ptucker_chicago-crime-geo_r30_rep3.out 2>&1
rm -rf "$S"

S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/delicious-3d.tns $S > results/fig08_sota/shot_delicious-3d_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-1.tns $S > results/fig08_sota/shot_nell-1_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nell-2.tns $S > results/fig08_sota/shot_nell-2_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/amazon-reviews.tns $S > results/fig08_sota/shot_amazon-reviews_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/flickr-3d.tns $S > results/fig08_sota/shot_flickr-3d_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-comm.tns $S > results/fig08_sota/shot_chicago-crime-comm_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/enron.tns $S > results/fig08_sota/shot_enron_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/nips.tns $S > results/fig08_sota/shot_nips_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*
S=out/scratch/fig08_sota/shot/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/S-HOT --scan --size-rank 30:30:30:30:30 --use-coreloss --use-iteration --iteration 3 --size-thread 96 $DATA/chicago-crime-geo.tns $S > results/fig08_sota/shot_chicago-crime-geo_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns.db*

S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/delicious-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/delicious-3d.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_delicious-3d_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/delicious-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-1.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-1_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-1.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/nell-2; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nell-2.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nell-2_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nell-2.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/amazon-reviews.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_amazon-reviews_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/amazon-reviews.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/flickr-3d; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/flickr-3d.tns --tensor-order 3 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_flickr-3d_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/flickr-3d.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-comm.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-comm_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-comm.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_enron_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/nips; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/nips.tns --tensor-order 4 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_nips_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/nips.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r30_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r30_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF
S=out/scratch/fig08_sota/ftcom/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/FTcom --train-path $DATA/chicago-crime-geo.tns --tensor-order 5 --result-path $S --rank-size 30 --iteration-size 3 --thread-size 96 --lambda 0.001 > results/fig08_sota/ftcom_chicago-crime-geo_r30_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/chicago-crime-geo.tns_GTF

S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_delicious-3d_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_delicious-3d_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/delicious-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/delicious-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/delicious-3d.tns > out/test/delicious-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/delicious-3d.tns out/test/delicious-3d.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_delicious-3d_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_nell-1_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_nell-1_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-1; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-1.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-1.tns > out/test/nell-1.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-1.tns out/test/nell-1.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_nell-1_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_nell-2_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_nell-2_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nell-2; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nell-2.test ] || { mkdir -p out/test; head -n 10000 $DATA/nell-2.tns > out/test/nell-2.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nell-2.tns out/test/nell-2.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_nell-2_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_amazon-reviews_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_amazon-reviews_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/amazon-reviews; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/amazon-reviews.test ] || { mkdir -p out/test; head -n 10000 $DATA/amazon-reviews.tns > out/test/amazon-reviews.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/amazon-reviews.tns out/test/amazon-reviews.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_amazon-reviews_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_flickr-3d_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_flickr-3d_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/flickr-3d; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/flickr-3d.test ] || { mkdir -p out/test; head -n 10000 $DATA/flickr-3d.tns > out/test/flickr-3d.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/flickr-3d.tns out/test/flickr-3d.test $S/ 3 30 30 30 0.8 96 > results/fig08_sota/vest_flickr-3d_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-comm; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-comm.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-comm.tns > out/test/chicago-crime-comm.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-comm.tns out/test/chicago-crime-comm.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_chicago-crime-comm_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_enron_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_enron_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/enron; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/enron.test ] || { mkdir -p out/test; head -n 10000 $DATA/enron.tns > out/test/enron.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/enron.tns out/test/enron.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_enron_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_nips_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_nips_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/nips; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/nips.test ] || { mkdir -p out/test; head -n 10000 $DATA/nips.tns > out/test/nips.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/nips.tns out/test/nips.test $S/ 4 30 30 30 30 0.8 96 > results/fig08_sota/vest_nips_r30_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 30 30 30 30 30 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r30_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 30 30 30 30 30 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r30_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig08_sota/vest/chicago-crime-geo; rm -rf "$S"; mkdir -p "$S"
[ -f out/test/chicago-crime-geo.test ] || { mkdir -p out/test; head -n 10000 $DATA/chicago-crime-geo.tns > out/test/chicago-crime-geo.test; }
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 12000 ./baselines/VeST $DATA/chicago-crime-geo.tns out/test/chicago-crime-geo.test $S/ 5 30 30 30 30 30 0.8 96 > results/fig08_sota/vest_chicago-crime-geo_r30_rep3.out 2>&1
rm -rf "$S"

/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 30 1 > results/fig08_sota/gta_delicious-3d_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 30 1 > results/fig08_sota/gta_delicious-3d_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/delicious-3d.tns 30 1 > results/fig08_sota/gta_delicious-3d_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 30 1 > results/fig08_sota/gta_nell-1_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 30 1 > results/fig08_sota/gta_nell-1_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-1.tns 30 1 > results/fig08_sota/gta_nell-1_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 30 1 > results/fig08_sota/gta_nell-2_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 30 1 > results/fig08_sota/gta_nell-2_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nell-2.tns 30 1 > results/fig08_sota/gta_nell-2_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 30 1 > results/fig08_sota/gta_amazon-reviews_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 30 1 > results/fig08_sota/gta_amazon-reviews_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/amazon-reviews.tns 30 1 > results/fig08_sota/gta_amazon-reviews_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 30 1 > results/fig08_sota/gta_flickr-3d_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 30 1 > results/fig08_sota/gta_flickr-3d_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/flickr-3d.tns 30 1 > results/fig08_sota/gta_flickr-3d_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 30 1 > results/fig08_sota/gta_chicago-crime-comm_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 30 1 > results/fig08_sota/gta_chicago-crime-comm_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-comm.tns 30 1 > results/fig08_sota/gta_chicago-crime-comm_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 30 1 > results/fig08_sota/gta_enron_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 30 1 > results/fig08_sota/gta_enron_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/enron.tns 30 1 > results/fig08_sota/gta_enron_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 30 1 > results/fig08_sota/gta_nips_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 30 1 > results/fig08_sota/gta_nips_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/nips.tns 30 1 > results/fig08_sota/gta_nips_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 30 1 > results/fig08_sota/gta_chicago-crime-geo_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 30 1 > results/fig08_sota/gta_chicago-crime-geo_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/chicago-crime-geo.tns 30 1 > results/fig08_sota/gta_chicago-crime-geo_r30_rep3.out 2>&1

/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_delicious-3d_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_delicious-3d_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_delicious-3d_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_nell-1_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_nell-1_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-1.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_nell-1_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_nell-2_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_nell-2_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nell-2.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_nell-2_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_amazon-reviews_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_flickr-3d_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_flickr-3d_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 30 -g 1 > results/fig08_sota/gputucker_flickr-3d_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_chicago-crime-comm_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_enron_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_enron_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_enron_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_nips_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_nips_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/nips.tns -o 4 -r 30 -g 1 > results/fig08_sota/gputucker_nips_r30_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r30_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r30_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -g 1 > results/fig08_sota/gputucker_chicago-crime-geo_r30_rep3.out 2>&1

O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/delicious-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/delicious-3d.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_delicious-3d_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-1.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-1_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-2; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nell-2.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nell-2_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/amazon-reviews.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_amazon-reviews_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/flickr-3d; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/flickr-3d.tns -o 3 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_flickr-3d_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-comm; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-comm.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-comm_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_enron_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nips; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/nips.tns -o 4 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_nips_r30_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r30_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r30_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/chicago-crime-geo; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/chicago-crime-geo.tns -o 5 -r 30 -g 1 -c 4 -H 300 -O $O -a > results/fig08_sota/gsptucker_chicago-crime-geo_r30_rep3.out 2>&1
rm -rf "$O"

[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_delicious-3d_r30_rep1.out 2>&1
[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_delicious-3d_r30_rep2.out 2>&1
[ -f out/parti_dims/delicious-3d.dims ] || tools/parti_dims.sh $DATA/delicious-3d.tns out/parti_dims/delicious-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/delicious-3d.dims $DATA/delicious-3d.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_delicious-3d_r30_rep3.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_nell-1_r30_rep1.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_nell-1_r30_rep2.out 2>&1
[ -f out/parti_dims/nell-1.dims ] || tools/parti_dims.sh $DATA/nell-1.tns out/parti_dims/nell-1.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-1.dims $DATA/nell-1.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_nell-1_r30_rep3.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_nell-2_r30_rep1.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_nell-2_r30_rep2.out 2>&1
[ -f out/parti_dims/nell-2.dims ] || tools/parti_dims.sh $DATA/nell-2.tns out/parti_dims/nell-2.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nell-2.dims $DATA/nell-2.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_nell-2_r30_rep3.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_amazon-reviews_r30_rep1.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_amazon-reviews_r30_rep2.out 2>&1
[ -f out/parti_dims/amazon-reviews.dims ] || tools/parti_dims.sh $DATA/amazon-reviews.tns out/parti_dims/amazon-reviews.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/amazon-reviews.dims $DATA/amazon-reviews.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_amazon-reviews_r30_rep3.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_flickr-3d_r30_rep1.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_flickr-3d_r30_rep2.out 2>&1
[ -f out/parti_dims/flickr-3d.dims ] || tools/parti_dims.sh $DATA/flickr-3d.tns out/parti_dims/flickr-3d.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/flickr-3d.dims $DATA/flickr-3d.tns) 30 30 30 0 1 2" > results/fig08_sota/parti_flickr-3d_r30_rep3.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r30_rep1.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r30_rep2.out 2>&1
[ -f out/parti_dims/chicago-crime-comm.dims ] || tools/parti_dims.sh $DATA/chicago-crime-comm.tns out/parti_dims/chicago-crime-comm.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-comm.dims $DATA/chicago-crime-comm.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_chicago-crime-comm_r30_rep3.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_enron_r30_rep1.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_enron_r30_rep2.out 2>&1
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_enron_r30_rep3.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_nips_r30_rep1.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_nips_r30_rep2.out 2>&1
[ -f out/parti_dims/nips.dims ] || tools/parti_dims.sh $DATA/nips.tns out/parti_dims/nips.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/nips.dims $DATA/nips.tns) 30 30 30 30 0 1 2 3" > results/fig08_sota/parti_nips_r30_rep3.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 30 30 30 30 30 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r30_rep1.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 30 30 30 30 30 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r30_rep2.out 2>&1
[ -f out/parti_dims/chicago-crime-geo.dims ] || tools/parti_dims.sh $DATA/chicago-crime-geo.tns out/parti_dims/chicago-crime-geo.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/chicago-crime-geo.dims $DATA/chicago-crime-geo.tns) 30 30 30 30 30 0 1 2 3 4" > results/fig08_sota/parti_chicago-crime-geo_r30_rep3.out 2>&1

rm -rf "$BLOCKS/fig08_sota"
