#!/usr/bin/env bash
# Writes the header ParTI! expects in front of a .tns file: the order on the first line and the largest index
# of every mode on the second line.
#   tools/parti_dims.sh <input.tns> <output.dims>
set -eu
awk 'NR == 1 { n = NF - 1 } { for (i = 1; i < NF; i++) if ($i + 0 > m[i]) m[i] = $i + 0 }
     END { print n; s = ""; for (i = 1; i <= n; i++) s = s (i > 1 ? " " : "") m[i]; print s }' "$1" > "$2"
