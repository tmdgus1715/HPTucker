#!/usr/bin/env python3
"""Row-wise fit after the mode-0 update (Fig. 6(a)).

For each row i, the fit f_i = 1 - ||r_i|| / ||x_i|| of the FP64 solution and of the tensor core solution; the
residuals of both are evaluated exactly with the FP64 statistics B_i, c_i.

  rowfit.py <fp64_prefix> <tc_prefix> <rank> <counts.npy> <"row value" txt or per-row sum of x^2 .npy> <out.npz>
"""
import sys
import numpy as np

LAM = 1e-3
ref_p, tst_p, R, cnt_p, val_p, out_p = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4], sys.argv[5], sys.argv[6]
tri = R * (R + 1) // 2
n = np.load(cnt_p); rows = n.size
if val_p.endswith(".npy"):
    xx = np.load(val_p)                                                                     # per-row sum of x^2
else:
    iv = np.fromfile(val_p, dtype=np.float64, sep=" ").reshape(-1, 2)
    xx = np.bincount(iv[:, 0].astype(np.int64) - 1, weights=iv[:, 1] ** 2, minlength=rows)   # per-row sum of x^2
    del iv


def load(prefix):
    a = np.memmap(prefix + "_ax0.bin", dtype=np.float64, mode="r")
    return a[:rows * tri].reshape(rows, tri), a[rows * tri:].reshape(rows, R)


Br, cr = load(ref_p); Bt, ct = load(tst_p)
iu = np.triu_indices(R)
res = np.zeros(rows); dres = np.zeros(rows)
STEP = 200_000
for s in range(0, rows, STEP):
    e = min(rows, s + STEP)
    def full(Bp):
        M = np.zeros((e - s, R, R)); M[:, iu[0], iu[1]] = Bp[s:e]; M[:, iu[1], iu[0]] = Bp[s:e]; return M
    Mr, Mt = full(Br), full(Bt); eye = LAM * np.eye(R)
    c = np.asarray(cr[s:e])
    ar = np.linalg.solve(Mr + eye, c[..., None])[..., 0]
    at = np.linalg.solve(Mt + eye, np.asarray(ct[s:e])[..., None])[..., 0]
    # residual of the FP64 solution: r = sum x^2 - 2 a^T c + a^T B a
    # increase for the tensor core solution: d^T (B + lam I) d - lam (||a~||^2 - ||a||^2), d = a~ - a
    res[s:e] = xx[s:e] - 2 * (ar * c).sum(1) + np.einsum("ij,ijk,ik->i", ar, Mr, ar)
    d = at - ar
    dres[s:e] = np.einsum("ij,ijk,ik->i", d, Mr + eye, d) - LAM * ((at ** 2).sum(1) - (ar ** 2).sum(1))
res = np.maximum(res, 0)
np.savez_compressed(out_p, n=n, xx=xx, res=res, dres=dres)
X2 = xx.sum(); RES = res.sum(); DR = dres.sum()
fit = lambda r, x: 1 - np.sqrt(max(r, 0) / x)
print(f"mode 0 after the update: fit FP64 {fit(RES, X2):.6f}  tensor cores {fit(RES + DR, X2):.6f}  "
      f"diff {fit(RES + DR, X2) - fit(RES, X2):+.2e}")
print(f"{'n_i':>12} {'n_i/R':>7} {'rows':>9} {'nnz sh.':>7} | {'fit FP64':>9} {'fit TC':>9} {'diff':>10} | {'res. share':>10}")
edges = sorted(set(list(range(1, 2 * R + 1)) + [int(round(2 * R * 1.5 ** k)) for k in range(1, 30)]))
for lo, hi in zip(edges, edges[1:] + [10 ** 12]):
    m = (n >= lo) & (n < hi)
    if not m.any():
        continue
    r, x, dr = res[m].sum(), xx[m].sum(), dres[m].sum()
    lab = f"{lo}" if hi == lo + 1 else f"{lo}~{min(hi - 1, int(n.max()))}"
    print(f"{lab:>12} {lo / R:7.2f} {m.sum():9d} {n[m].sum() / n.sum():7.3f} | {fit(r, x):9.6f} {fit(r + dr, x):9.6f} "
          f"{fit(r + dr, x) - fit(r, x):+10.2e} | {dr / DR:10.3f}")
