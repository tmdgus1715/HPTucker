#!/usr/bin/env python3
import sys
import numpy as np

idx = np.fromfile(sys.argv[3], dtype=np.int64, sep="\n")
cnt = np.bincount(idx - 1, minlength=int(sys.argv[2]))
np.save(sys.argv[1], cnt)
print("nnz", idx.size, "rows", cnt.size, "nonempty", int((cnt > 0).sum()), "max", int(cnt.max()))
