#!/usr/bin/env bash
set -eu
awk 'NR == 1 { n = NF - 1 } { for (i = 1; i < NF; i++) if ($i + 0 > m[i]) m[i] = $i + 0 }
     END { print n; s = ""; for (i = 1; i <= n; i++) s = s (i > 1 ? " " : "") m[i]; print s }' "$1" > "$2"
