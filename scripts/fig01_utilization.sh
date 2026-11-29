#!/usr/bin/env bash
# Fig. 1 — CPU–GPU utilization over one iteration on EE

set -u
cd "$(dirname "$0")/.."
DATA="${DATA:-datasets}"
BLOCKS="${BLOCKS:-out/blocks}"
OUT=results/fig01_utilization
mkdir -p $OUT out/parti_dims
PARTI_DEV="${PARTI_DEV:-$(./baselines/ParTI-detect-devices 2>&1 | awk '/CUDA:/{print $1; exit}')}"
NSYS="nsys profile -t cuda --sample=process-tree --sampling-period=8000000 --cpuctxsw=process-tree --backtrace=fp --force-overwrite=true"
[ -f out/parti_dims/enron.dims ] || tools/parti_dims.sh $DATA/enron.tns out/parti_dims/enron.dims
[ -f $OUT/enron.test ] || head -n 10000 $DATA/enron.tns > $OUT/enron.test

for k in 1 2 3; do
  B=$BLOCKS/fig01/enron_r10; rm -rf "$B"; mkdir -p "$B"
  python3 tools/run_until.py $OUT/hptucker_rep$k.out - - -- $NSYS --session-new=fig01_hptucker -o $OUT/hptucker_rep$k ./bin/HPTucker -i $DATA/enron.tns -o 4 -r 10 -m 2 -b $B
  rm -rf "$B"
  python3 tools/run_until.py $OUT/gputucker_rep$k.out '^iter2 :' 'nsys stop --session=fig01_gputucker' -- $NSYS --session-new=fig01_gputucker -o $OUT/gputucker_rep$k ./baselines/GPUTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1
  O=out/gsptucker/enron; rm -rf "$O"; mkdir -p "$O"
  python3 tools/run_until.py $OUT/gsptucker_rep$k.out '^iter2 :' 'nsys stop --session=fig01_gsptucker' -- $NSYS --session-new=fig01_gsptucker -o $OUT/gsptucker_rep$k ./baselines/GSPTucker-it3 -i $DATA/enron.tns -o 4 -r 10 -g 1 -c 4 -H 300 -O $O -a
  rm -rf "$O"
  python3 tools/run_until.py $OUT/gta_rep$k.out '^iter2 :' 'nsys stop --session=fig01_gta' -- $NSYS --session-new=fig01_gta -o $OUT/gta_rep$k ./baselines/GTA-it3 $DATA/enron.tns 10 1
  python3 tools/run_until.py $OUT/parti_rep$k.out '^\[Tucker Decomp\]: Iter 2, n = 0' 'nsys stop --session=fig01_parti' -- $NSYS --session-new=fig01_parti -o $OUT/parti_rep$k bash -c "exec ./baselines/ParTI-tucker --dev $PARTI_DEV <(cat out/parti_dims/enron.dims $DATA/enron.tns) 10 10 10 10 0 1 2 3"
  python3 tools/run_until.py $OUT/cft_rep$k.out - - -- $NSYS --session-new=fig01_cft -o $OUT/cft_rep$k ./baselines/CFT-TC-o4 $DATA/enron.tns $OUT/enron.test 16 4 16 1 0.001 0.05 0.01 0.001 0.05 0.01
  for m in hptucker gputucker gsptucker gta parti cft; do
    nsys export --type sqlite --force-overwrite=true -o $OUT/${m}_rep$k.sqlite $OUT/${m}_rep$k.nsys-rep
  done
done
