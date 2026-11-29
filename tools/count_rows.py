#!/usr/bin/env python3
"""Counts the nonzero entries of each mode-0 row (Fig. 6).

  count_rows.py <out.npy> <mode-0 dimension> <file with the first column of the .tns (1-based)>
"""
import sys
import numpy as np

idx = np.fromfile(sys.argv[3], dtype=np.int64, sep="\n")
cnt = np.bincount(idx - 1, minlength=int(sys.argv[2]))
np.save(sys.argv[1], cnt)
print("nnz", idx.size, "rows", cnt.size, "nonempty", int((cnt > 0).sum()), "max", int(cnt.max()))
