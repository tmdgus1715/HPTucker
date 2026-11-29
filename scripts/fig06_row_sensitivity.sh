#!/usr/bin/env bash
# Fig. 6 — Row sensitivity to tensor core contraction on N1

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
OUT=results/fig06_row_sensitivity
mkdir -p $OUT

awk '{print $1}' $DATA/nell-1.tns > $OUT/nell-1.col0
python3 tools/count_rows.py $OUT/nell-1_ax0_counts.npy 2902330 $OUT/nell-1.col0
awk '{print $1, $NF}' $DATA/nell-1.tns > $OUT/nell-1.col0val

for R in 10 20 30; do
  for M in fp64 tc; do
    if [ $M = fp64 ]; then K="--pbc-mode atomic"; else K="--tc-min-row 1"; fi
    B=$BLOCKS/fig06/n1_r${R}_$M; rm -rf "$B"; mkdir -p "$B"
    timeout -k 60 12000 ./bin/HPTucker -i $DATA/nell-1.tns -o 3 -r $R -m 1 -t 1 -b $B -c 0 -P 1,1,16 $K --dump-bc $OUT/n1_r${R}_$M --dump-bc-axis 0 > $OUT/n1_r${R}_$M.out 2>&1
    rm -rf "$B"
  done
  python3 tools/rowfit.py $OUT/n1_r${R}_fp64 $OUT/n1_r${R}_tc $R $OUT/nell-1_ax0_counts.npy $OUT/nell-1.col0val $OUT/n1_r${R}_fit.npz > $OUT/n1_r${R}.rowfit.txt
  python3 tools/rowerr.py $OUT/n1_r${R}_fp64 $OUT/n1_r${R}_tc $R $OUT/nell-1_ax0_counts.npy $OUT/n1_r${R}.npz > $OUT/n1_r${R}.rowerr.txt
done
rm -f $OUT/nell-1.col0 $OUT/nell-1.col0val
