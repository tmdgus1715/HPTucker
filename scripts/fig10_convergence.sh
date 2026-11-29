#!/usr/bin/env bash
# Fig. 10 — Convergence with respect to cumulative time

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig10_convergence

B=$BLOCKS/fig10_convergence/tf32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_enron_r10_rep1.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_enron_r10_rep2.out 2>&1
B=$BLOCKS/fig10_convergence/tf32/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 30 -b $B > results/fig10_convergence/tf32_enron_r10_rep3.out 2>&1

B=$BLOCKS/fig10_convergence/fp64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_nell-1_r10_rep1.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_nell-1_r10_rep2.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/nell-1_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_nell-1_r10_rep3.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_amazon-reviews_r10_rep1.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_amazon-reviews_r10_rep2.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/amazon-reviews_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/amazon-reviews.tns -o 3 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_amazon-reviews_r10_rep3.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_enron_r10_rep1.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_enron_r10_rep2.out 2>&1
B=$BLOCKS/fig10_convergence/fp64/enron_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 86400 ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 30 -b $B --fp64 > results/fig10_convergence/fp64_enron_r10_rep3.out 2>&1


S=out/scratch/fig10_convergence/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/P-Tucker-it30-sameinit $DATA/nell-1.tns $S/ 3 10 96 > results/fig10_convergence/ptucker_nell-1_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig10_convergence/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/P-Tucker-it30-sameinit $DATA/nell-1.tns $S/ 3 10 96 > results/fig10_convergence/ptucker_nell-1_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig10_convergence/ptucker/nell-1; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/P-Tucker-it30-sameinit $DATA/nell-1.tns $S/ 3 10 96 > results/fig10_convergence/ptucker_nell-1_r10_rep3.out 2>&1
rm -rf "$S"
S=out/scratch/fig10_convergence/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/P-Tucker-it30-sameinit $DATA/enron.tns $S/ 4 10 96 > results/fig10_convergence/ptucker_enron_r10_rep1.out 2>&1
rm -rf "$S"
S=out/scratch/fig10_convergence/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/P-Tucker-it30-sameinit $DATA/enron.tns $S/ 4 10 96 > results/fig10_convergence/ptucker_enron_r10_rep2.out 2>&1
rm -rf "$S"
S=out/scratch/fig10_convergence/ptucker/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/P-Tucker-it30-sameinit $DATA/enron.tns $S/ 4 10 96 > results/fig10_convergence/ptucker_enron_r10_rep3.out 2>&1
rm -rf "$S"

S=out/scratch/fig10_convergence/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 30 --thread-size 96 --lambda 0.001 > results/fig10_convergence/ftcom_enron_r10_rep1.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig10_convergence/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 30 --thread-size 96 --lambda 0.001 > results/fig10_convergence/ftcom_enron_r10_rep2.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF
S=out/scratch/fig10_convergence/ftcom/enron; rm -rf "$S"; mkdir -p "$S"
OMP_NUM_THREADS=96 /usr/bin/time -v timeout -k 60 86400 ./baselines/FTcom --train-path $DATA/enron.tns --tensor-order 4 --result-path $S --rank-size 10 --iteration-size 30 --thread-size 96 --lambda 0.001 > results/fig10_convergence/ftcom_enron_r10_rep3.out 2>&1
rm -rf "$S"
rm -f $DATA/enron.tns_GTF

/usr/bin/time -v timeout -k 60 86400 ./baselines/GTA-it30 $DATA/nell-1.tns 10 1 > results/fig10_convergence/gta_nell-1_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GTA-it30 $DATA/nell-1.tns 10 1 > results/fig10_convergence/gta_nell-1_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GTA-it30 $DATA/nell-1.tns 10 1 > results/fig10_convergence/gta_nell-1_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GTA-it30 $DATA/enron.tns 10 1 > results/fig10_convergence/gta_enron_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GTA-it30 $DATA/enron.tns 10 1 > results/fig10_convergence/gta_enron_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GTA-it30 $DATA/enron.tns 10 1 > results/fig10_convergence/gta_enron_r10_rep3.out 2>&1

/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 > results/fig10_convergence/gputucker_amazon-reviews_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 > results/fig10_convergence/gputucker_amazon-reviews_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 > results/fig10_convergence/gputucker_amazon-reviews_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 > results/fig10_convergence/gputucker_nell-1_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 > results/fig10_convergence/gputucker_nell-1_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 > results/fig10_convergence/gputucker_nell-1_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/enron.tns -o 4 -r 10 -g 1 > results/fig10_convergence/gputucker_enron_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/enron.tns -o 4 -r 10 -g 1 > results/fig10_convergence/gputucker_enron_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 86400 ./baselines/GPUTucker-it30 -i $DATA/enron.tns -o 4 -r 10 -g 1 > results/fig10_convergence/gputucker_enron_r10_rep3.out 2>&1

O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_amazon-reviews_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_amazon-reviews_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/amazon-reviews; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/amazon-reviews.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_amazon-reviews_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_nell-1_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_nell-1_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/nell-1; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/nell-1.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_nell-1_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/enron.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_enron_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/enron.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_enron_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 86400 ./baselines/GSPTucker-it30 -i $DATA/enron.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig10_convergence/gsptucker_enron_r10_rep3.out 2>&1
rm -rf "$O"

rm -rf "$BLOCKS/fig10_convergence"
