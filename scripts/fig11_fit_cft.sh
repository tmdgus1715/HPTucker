#!/usr/bin/env bash
# Fig. 11 — Fit over time of HPTucker and CFT+TC

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig11_fit_cft

B=$BLOCKS/fig11_fit_cft/tf32/delicious-3d_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_delicious-3d_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/delicious-3d_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_delicious-3d_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/delicious-3d_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/delicious-3d.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_delicious-3d_r16_rep3.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nell-1_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nell-1_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nell-1_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nell-1_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nell-1_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nell-1_r16_rep3.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nell-2_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nell-2_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nell-2_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nell-2_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nell-2_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-2.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nell-2_r16_rep3.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/amazon-reviews_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_amazon-reviews_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/amazon-reviews_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_amazon-reviews_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/amazon-reviews_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_amazon-reviews_r16_rep3.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/flickr-3d_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_flickr-3d_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/flickr-3d_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_flickr-3d_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/flickr-3d_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/flickr-3d.tns -o 3 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_flickr-3d_r16_rep3.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/chicago-crime-comm_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_chicago-crime-comm_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/chicago-crime-comm_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_chicago-crime-comm_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/chicago-crime-comm_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/chicago-crime-comm.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_chicago-crime-comm_r16_rep3.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/enron_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_enron_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/enron_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_enron_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/enron_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_enron_r16_rep3.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nips_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nips_r16_rep1.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nips_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nips_r16_rep2.out 2>&1
B=$BLOCKS/fig11_fit_cft/tf32/nips_r16; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nips.tns -o 4 -r 16 -m 30 -b $B > results/fig11_fit_cft/tf32_nips_r16_rep3.out 2>&1


for k in 1 2 3; do
  for spec in delicious-3d:3 nell-1:3 nell-2:3 amazon-reviews:3 flickr-3d:3 chicago-crime-comm:4 enron:4 nips:4; do
    ds=${spec%%:*}; N=${spec##*:}
    hp_time=$(awk '/^iter[0-9]+ :/ {t += $NF} END {print t}' results/fig11_fit_cft/tf32_${ds}_r16_rep$k.out)
    python3 tools/reach_runner.py --exe ./baselines/CFT-TC-o$N --dataset $ds --order $N --input $DATA/$ds.tns \
      --hp-time $hp_time --out results/fig11_fit_cft/cft_rep$k
  done
done

rm -rf "$BLOCKS/fig11_fit_cft"
