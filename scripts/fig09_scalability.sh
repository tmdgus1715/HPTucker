#!/usr/bin/env bash
# Fig. 9 — Scalability on synthetic tensors

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
mkdir -p results/fig09_scalability

B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_3_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_3_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_3_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_3_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_3_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_3_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_4_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_4_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_4_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_4_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_4_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_4_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_5_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_5_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_5_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_5_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_5_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_5_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_6_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_6_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_6_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_6_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_ord3m_6_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_ord3m_6_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_10k_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_10k.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_10k_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_10k_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_10k.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_10k_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_10k_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_10k.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_10k_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_100k_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_100k.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_100k_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_100k_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_100k.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_100k_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_100k_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_100k.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_100k_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_1m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_1m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_1m_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_1m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_1m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_1m_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_1m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_1m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_1m_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_10m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_10m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_10m_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_10m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_10m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_10m_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_dim_10m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_dim_10m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_dim_10m_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_1m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_1m_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_1m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_1m_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_1m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_1m_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_10m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_10m_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_10m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_10m_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_10m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_10m_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_100m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_100m_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_100m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_100m_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_100m_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_100m_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_1b_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_1b_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_1b_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_1b_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_1b_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_1b_r10_rep3.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_3b_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_3b_r10_rep1.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_3b_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_3b_r10_rep2.out 2>&1
B=$BLOCKS/fig09_scalability/tf32/syn_nnz_3b_r10; rm -rf "$B"; mkdir -p "$B"
/usr/bin/time -v timeout -k 60 12000 ./bin/HPTucker -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -m 3 -b $B > results/fig09_scalability/tf32_syn_nnz_3b_r10_rep3.out 2>&1

PARTI_DEV="${PARTI_DEV:-$(./baselines/ParTI-detect-devices 2>&1 | awk '/CUDA:/{print $1; exit}')}"
mkdir -p out/parti_dims

/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_3.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_3_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_3.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_3_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_3.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_3_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_4.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_4_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_4.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_4_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_4.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_4_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_5.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_5_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_5.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_5_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_5.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_5_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_6.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_6_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_6.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_6_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_ord3m_6.tns 10 1 > results/fig09_scalability/gta_syn_ord3m_6_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_10k.tns 10 1 > results/fig09_scalability/gta_syn_dim_10k_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_10k.tns 10 1 > results/fig09_scalability/gta_syn_dim_10k_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_10k.tns 10 1 > results/fig09_scalability/gta_syn_dim_10k_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_100k.tns 10 1 > results/fig09_scalability/gta_syn_dim_100k_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_100k.tns 10 1 > results/fig09_scalability/gta_syn_dim_100k_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_100k.tns 10 1 > results/fig09_scalability/gta_syn_dim_100k_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_1m.tns 10 1 > results/fig09_scalability/gta_syn_dim_1m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_1m.tns 10 1 > results/fig09_scalability/gta_syn_dim_1m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_1m.tns 10 1 > results/fig09_scalability/gta_syn_dim_1m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_10m.tns 10 1 > results/fig09_scalability/gta_syn_dim_10m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_10m.tns 10 1 > results/fig09_scalability/gta_syn_dim_10m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_dim_10m.tns 10 1 > results/fig09_scalability/gta_syn_dim_10m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_1m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_1m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_1m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_1m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_1m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_1m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_10m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_10m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_10m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_10m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_10m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_10m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_100m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_100m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_100m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_100m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_100m.tns 10 1 > results/fig09_scalability/gta_syn_nnz_100m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_1b.tns 10 1 > results/fig09_scalability/gta_syn_nnz_1b_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_1b.tns 10 1 > results/fig09_scalability/gta_syn_nnz_1b_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_1b.tns 10 1 > results/fig09_scalability/gta_syn_nnz_1b_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_3b.tns 10 1 > results/fig09_scalability/gta_syn_nnz_3b_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_3b.tns 10 1 > results/fig09_scalability/gta_syn_nnz_3b_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GTA-it3 $DATA/syn_nnz_3b.tns 10 1 > results/fig09_scalability/gta_syn_nnz_3b_r10_rep3.out 2>&1

/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_3_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_3_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_3_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_4_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_4_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_4_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_5_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_5_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_5_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_6_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_6_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_ord3m_6_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_10k.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_10k_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_10k.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_10k_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_10k.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_10k_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_100k.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_100k_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_100k.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_100k_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_100k.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_100k_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_1m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_1m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_1m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_1m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_1m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_1m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_10m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_10m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_10m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_10m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_dim_10m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_dim_10m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_1m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_1m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_1m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_10m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_10m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_10m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_100m_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_100m_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_100m_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_1b_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_1b_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_1b_r10_rep3.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_3b_r10_rep1.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_3b_r10_rep2.out 2>&1
/usr/bin/time -v timeout -k 60 12000 ./baselines/GPUTucker-it3 -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -g 1 > results/fig09_scalability/gputucker_syn_nnz_3b_r10_rep3.out 2>&1

O=out/gsptucker/syn_ord3m_3; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_3_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_3; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_3_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_3; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_3.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_3_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_4; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_4_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_4; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_4_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_4; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_4.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_4_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_5; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_5_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_5; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_5_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_5; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_5.tns -o 5 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_5_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_6; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_6_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_6; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_6_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_ord3m_6; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_ord3m_6.tns -o 6 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_ord3m_6_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_10k; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_10k.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_10k_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_10k; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_10k.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_10k_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_10k; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_10k.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_10k_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_100k; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_100k.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_100k_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_100k; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_100k.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_100k_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_100k; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_100k.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_100k_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_1m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_1m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_1m_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_1m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_1m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_1m_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_1m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_1m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_1m_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_10m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_10m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_10m_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_10m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_10m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_10m_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_dim_10m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_dim_10m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_dim_10m_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_1m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_1m_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_1m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_1m_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_1m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_1m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_1m_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_10m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_10m_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_10m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_10m_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_10m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_10m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_10m_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_100m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_100m_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_100m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_100m_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_100m; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_100m.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_100m_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_1b; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_1b_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_1b; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_1b_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_1b; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_1b.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_1b_r10_rep3.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_3b; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_3b_r10_rep1.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_3b; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_3b_r10_rep2.out 2>&1
rm -rf "$O"
O=out/gsptucker/syn_nnz_3b; rm -rf "$O"; mkdir -p "$O"
/usr/bin/time -v timeout -k 60 12000 ./baselines/GSPTucker-it3 -i $DATA/syn_nnz_3b.tns -o 3 -r 10 -g 1 -c 4 -H 300 -O $O -a > results/fig09_scalability/gsptucker_syn_nnz_3b_r10_rep3.out 2>&1
rm -rf "$O"

[ -f out/parti_dims/syn_ord3m_3.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_3.tns out/parti_dims/syn_ord3m_3.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_3.dims $DATA/syn_ord3m_3.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_ord3m_3_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_ord3m_3.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_3.tns out/parti_dims/syn_ord3m_3.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_3.dims $DATA/syn_ord3m_3.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_ord3m_3_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_ord3m_3.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_3.tns out/parti_dims/syn_ord3m_3.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_3.dims $DATA/syn_ord3m_3.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_ord3m_3_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_ord3m_4.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_4.tns out/parti_dims/syn_ord3m_4.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_4.dims $DATA/syn_ord3m_4.tns) 10 10 10 10 0 1 2 3" > results/fig09_scalability/parti_syn_ord3m_4_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_ord3m_4.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_4.tns out/parti_dims/syn_ord3m_4.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_4.dims $DATA/syn_ord3m_4.tns) 10 10 10 10 0 1 2 3" > results/fig09_scalability/parti_syn_ord3m_4_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_ord3m_4.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_4.tns out/parti_dims/syn_ord3m_4.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_4.dims $DATA/syn_ord3m_4.tns) 10 10 10 10 0 1 2 3" > results/fig09_scalability/parti_syn_ord3m_4_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_ord3m_5.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_5.tns out/parti_dims/syn_ord3m_5.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_5.dims $DATA/syn_ord3m_5.tns) 10 10 10 10 10 0 1 2 3 4" > results/fig09_scalability/parti_syn_ord3m_5_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_ord3m_5.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_5.tns out/parti_dims/syn_ord3m_5.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_5.dims $DATA/syn_ord3m_5.tns) 10 10 10 10 10 0 1 2 3 4" > results/fig09_scalability/parti_syn_ord3m_5_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_ord3m_5.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_5.tns out/parti_dims/syn_ord3m_5.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_5.dims $DATA/syn_ord3m_5.tns) 10 10 10 10 10 0 1 2 3 4" > results/fig09_scalability/parti_syn_ord3m_5_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_ord3m_6.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_6.tns out/parti_dims/syn_ord3m_6.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_6.dims $DATA/syn_ord3m_6.tns) 10 10 10 10 10 10 0 1 2 3 4 5" > results/fig09_scalability/parti_syn_ord3m_6_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_ord3m_6.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_6.tns out/parti_dims/syn_ord3m_6.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_6.dims $DATA/syn_ord3m_6.tns) 10 10 10 10 10 10 0 1 2 3 4 5" > results/fig09_scalability/parti_syn_ord3m_6_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_ord3m_6.dims ] || tools/parti_dims.sh $DATA/syn_ord3m_6.tns out/parti_dims/syn_ord3m_6.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_ord3m_6.dims $DATA/syn_ord3m_6.tns) 10 10 10 10 10 10 0 1 2 3 4 5" > results/fig09_scalability/parti_syn_ord3m_6_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_dim_10k.dims ] || tools/parti_dims.sh $DATA/syn_dim_10k.tns out/parti_dims/syn_dim_10k.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_10k.dims $DATA/syn_dim_10k.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_10k_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_dim_10k.dims ] || tools/parti_dims.sh $DATA/syn_dim_10k.tns out/parti_dims/syn_dim_10k.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_10k.dims $DATA/syn_dim_10k.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_10k_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_dim_10k.dims ] || tools/parti_dims.sh $DATA/syn_dim_10k.tns out/parti_dims/syn_dim_10k.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_10k.dims $DATA/syn_dim_10k.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_10k_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_dim_100k.dims ] || tools/parti_dims.sh $DATA/syn_dim_100k.tns out/parti_dims/syn_dim_100k.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_100k.dims $DATA/syn_dim_100k.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_100k_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_dim_100k.dims ] || tools/parti_dims.sh $DATA/syn_dim_100k.tns out/parti_dims/syn_dim_100k.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_100k.dims $DATA/syn_dim_100k.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_100k_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_dim_100k.dims ] || tools/parti_dims.sh $DATA/syn_dim_100k.tns out/parti_dims/syn_dim_100k.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_100k.dims $DATA/syn_dim_100k.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_100k_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_dim_1m.dims ] || tools/parti_dims.sh $DATA/syn_dim_1m.tns out/parti_dims/syn_dim_1m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_1m.dims $DATA/syn_dim_1m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_1m_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_dim_1m.dims ] || tools/parti_dims.sh $DATA/syn_dim_1m.tns out/parti_dims/syn_dim_1m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_1m.dims $DATA/syn_dim_1m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_1m_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_dim_1m.dims ] || tools/parti_dims.sh $DATA/syn_dim_1m.tns out/parti_dims/syn_dim_1m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_1m.dims $DATA/syn_dim_1m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_1m_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_dim_10m.dims ] || tools/parti_dims.sh $DATA/syn_dim_10m.tns out/parti_dims/syn_dim_10m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_10m.dims $DATA/syn_dim_10m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_10m_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_dim_10m.dims ] || tools/parti_dims.sh $DATA/syn_dim_10m.tns out/parti_dims/syn_dim_10m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_10m.dims $DATA/syn_dim_10m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_10m_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_dim_10m.dims ] || tools/parti_dims.sh $DATA/syn_dim_10m.tns out/parti_dims/syn_dim_10m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_dim_10m.dims $DATA/syn_dim_10m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_dim_10m_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_nnz_1m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_1m.tns out/parti_dims/syn_nnz_1m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_1m.dims $DATA/syn_nnz_1m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_1m_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_nnz_1m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_1m.tns out/parti_dims/syn_nnz_1m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_1m.dims $DATA/syn_nnz_1m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_1m_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_nnz_1m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_1m.tns out/parti_dims/syn_nnz_1m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_1m.dims $DATA/syn_nnz_1m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_1m_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_nnz_10m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_10m.tns out/parti_dims/syn_nnz_10m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_10m.dims $DATA/syn_nnz_10m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_10m_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_nnz_10m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_10m.tns out/parti_dims/syn_nnz_10m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_10m.dims $DATA/syn_nnz_10m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_10m_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_nnz_10m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_10m.tns out/parti_dims/syn_nnz_10m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_10m.dims $DATA/syn_nnz_10m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_10m_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_nnz_100m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_100m.tns out/parti_dims/syn_nnz_100m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_100m.dims $DATA/syn_nnz_100m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_100m_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_nnz_100m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_100m.tns out/parti_dims/syn_nnz_100m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_100m.dims $DATA/syn_nnz_100m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_100m_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_nnz_100m.dims ] || tools/parti_dims.sh $DATA/syn_nnz_100m.tns out/parti_dims/syn_nnz_100m.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_100m.dims $DATA/syn_nnz_100m.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_100m_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_nnz_1b.dims ] || tools/parti_dims.sh $DATA/syn_nnz_1b.tns out/parti_dims/syn_nnz_1b.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_1b.dims $DATA/syn_nnz_1b.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_1b_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_nnz_1b.dims ] || tools/parti_dims.sh $DATA/syn_nnz_1b.tns out/parti_dims/syn_nnz_1b.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_1b.dims $DATA/syn_nnz_1b.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_1b_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_nnz_1b.dims ] || tools/parti_dims.sh $DATA/syn_nnz_1b.tns out/parti_dims/syn_nnz_1b.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_1b.dims $DATA/syn_nnz_1b.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_1b_r10_rep3.out 2>&1
[ -f out/parti_dims/syn_nnz_3b.dims ] || tools/parti_dims.sh $DATA/syn_nnz_3b.tns out/parti_dims/syn_nnz_3b.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_3b.dims $DATA/syn_nnz_3b.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_3b_r10_rep1.out 2>&1
[ -f out/parti_dims/syn_nnz_3b.dims ] || tools/parti_dims.sh $DATA/syn_nnz_3b.tns out/parti_dims/syn_nnz_3b.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_3b.dims $DATA/syn_nnz_3b.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_3b_r10_rep2.out 2>&1
[ -f out/parti_dims/syn_nnz_3b.dims ] || tools/parti_dims.sh $DATA/syn_nnz_3b.tns out/parti_dims/syn_nnz_3b.dims
/usr/bin/time -v timeout -k 60 12000 bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/syn_nnz_3b.dims $DATA/syn_nnz_3b.tns) 10 10 10 0 1 2" > results/fig09_scalability/parti_syn_nnz_3b_r10_rep3.out 2>&1

rm -rf "$BLOCKS/fig09_scalability"
