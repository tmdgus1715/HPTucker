#!/usr/bin/env bash
# Real-world (FROSTT) and synthetic tensors of Table 3; `datasets.sh synthetic` generates the synthetic ones

set -eu
DATA="${DATA:-$(cd "$(dirname "$0")/.." && pwd)/datasets}"
GEN="$(cd "$(dirname "$0")/.." && pwd)/tools/gen_synth"
mkdir -p "$DATA"
cd "$DATA"

if [ "${1:-}" = synthetic ]; then
  gen() { local name=$1; shift; [ -f "$name.tns" ] && { echo "have $name.tns"; return; }; echo "==> $name.tns"
          "$GEN" "$@" --out "$name.tns" --no-row-tsv; }
  gen syn_ord3m_3 --order 3 --dims 100000,100000,100000 --nnz 3m
  gen syn_ord3m_4 --order 4 --dims 100000,100000,100000,100000 --nnz 3m
  gen syn_ord3m_5 --order 5 --dims 100000,100000,100000,100000,100000 --nnz 3m
  gen syn_ord3m_6 --order 6 --dims 100000,100000,100000,100000,100000,100000 --nnz 3m
  gen syn_dim_10k  --order 3 --dims 10000,10000,10000 --nnz 100m
  gen syn_dim_100k --order 3 --dims 100000,100000,100000 --nnz 100m
  gen syn_dim_1m   --order 3 --dims 1000000,1000000,1000000 --nnz 100m
  gen syn_dim_10m  --order 3 --dims 10000000,10000000,10000000 --nnz 100m
  gen syn_nnz_1m   --order 3 --dims 1000000,1000000,1000000 --nnz 1m
  gen syn_nnz_10m  --order 3 --dims 1000000,1000000,1000000 --nnz 10m
  gen syn_nnz_100m --order 3 --dims 1000000,1000000,1000000 --nnz 100m
  gen syn_nnz_1b   --order 3 --dims 1000000,1000000,1000000 --nnz 1b
  gen syn_nnz_3b   --order 3 --dims 1000000,1000000,1000000 --nnz 3b
  rm -f syn_*.meta.json
  exit 0
fi

FROSTT=https://s3.us-east-2.amazonaws.com/frostt/frostt_data
FILES=(
  "$FROSTT/delicious/delicious-3d.tns.gz"
  "$FROSTT/nell/nell-1.tns.gz"
  "$FROSTT/nell/nell-2.tns.gz"
  "$FROSTT/amazon/amazon-reviews.tns.gz"
  "$FROSTT/flickr/flickr-3d.tns.gz"
  "$FROSTT/chicago-crime/comm/chicago-crime-comm.tns.gz"
  "$FROSTT/enron/enron.tns.gz"
  "$FROSTT/nips/nips.tns.gz"
  "$FROSTT/chicago-crime/geo/chicago-crime-geo.tns.gz"
)
for url in "${FILES[@]}"; do
  gz="${url##*/}"; tns="${gz%.gz}"
  if [ -f "$tns" ]; then echo "have $tns"; continue; fi
  echo "==> $tns"
  wget -c -O "$gz" "$url"
  gzip -d "$gz"
done

echo
echo "Datasets in $DATA:"
ls -lh "$DATA"/*.tns 2>/dev/null | awk '{printf "  %-30s %s\n", $9, $5}'
