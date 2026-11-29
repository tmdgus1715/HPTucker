#!/usr/bin/env python3
"""Row-wise error of the tensor core contraction (Fig. 6(b), 6(c)).

From the same state, mode 0 is updated once in FP64 and once with tensor cores. For each row i, the normal
equation (B_i + lambda I) a_i = c_i is solved with both statistics, and the relative difference of the factor row
||a~_i - a_i|| / ||a_i|| and the condition number of B_i + lambda I are computed.

Input: two dumps written with --dump-bc <prefix> --dump-bc-axis 0 (<prefix>_ax0.bin, mode 0 in one
partition: [upper triangles of B rows | c rows], float64) and the per-row nonzero counts (count_rows.py).
Output: per-row values (npz) and a summary per row length.

  rowerr.py <fp64_prefix> <tc_prefix> <rank> <counts.npy> <out.npz>
"""
import sys
import numpy as np

LAM = 1e-3
ref_p, tst_p, R, cnt_p, out_p = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4], sys.argv[5]
tri = R * (R + 1) // 2
n = np.load(cnt_p)
rows = n.size


def load(prefix):
    a = np.memmap(prefix + "_ax0.bin", dtype=np.float64, mode="r")
    assert a.size == rows * (tri + R), (a.size, rows, tri + R)
    return a[:rows * tri].reshape(rows, tri), a[rows * tri:].reshape(rows, R)


Br, cr = load(ref_p)
Bt, ct = load(tst_p)
iu = np.triu_indices(R)
err = np.zeros(rows); dB = np.zeros(rows); dc = np.zeros(rows)
kfull = np.zeros(rows); keff = np.zeros(rows); anorm = np.zeros(rows)
STEP = 200_000
for s in range(0, rows, STEP):
    e = min(rows, s + STEP)
    def full(Bp):
        M = np.zeros((e - s, R, R))
        M[:, iu[0], iu[1]] = Bp[s:e]
        M[:, iu[1], iu[0]] = Bp[s:e]
        return M
    Mr, Mt = full(Br), full(Bt)
    eye = LAM * np.eye(R)
    ar = np.linalg.solve(Mr + eye, np.asarray(cr[s:e])[..., None])[..., 0]
    at = np.linalg.solve(Mt + eye, np.asarray(ct[s:e])[..., None])[..., 0]
    na = np.linalg.norm(ar, axis=1)
    anorm[s:e] = na
    err[s:e] = np.linalg.norm(at - ar, axis=1) / np.where(na > 0, na, 1)
    nB = np.linalg.norm(Mr, axis=(1, 2)); nc = np.linalg.norm(cr[s:e], axis=1)
    dB[s:e] = np.linalg.norm(Mt - Mr, axis=(1, 2)) / np.where(nB > 0, nB, 1)
    dc[s:e] = np.linalg.norm(np.asarray(ct[s:e]) - np.asarray(cr[s:e]), axis=1) / np.where(nc > 0, nc, 1)
    ev = np.linalg.eigvalsh(Mr)[:, ::-1]                    # descending
    kfull[s:e] = (ev[:, 0] + LAM) / (np.maximum(ev[:, -1], 0) + LAM)
    k = np.minimum(n[s:e], R).clip(1) - 1                   # the min(n_i, R)-th eigenvalue
    keff[s:e] = (ev[:, 0] + LAM) / (np.maximum(ev[np.arange(e - s), k], 0) + LAM)
np.savez_compressed(out_p, n=n, err=err, dB=dB, dc=dc, kfull=kfull, keff=keff, anorm=anorm)

ok = (n > 0) & (anorm > 0)
print(f"rows {rows}  used {ok.sum()}  rank {R}")
print(f"{'n_i':>12} {'n_i/R':>7} {'rows':>9} {'nnz sh.':>7} | {'err med':>9} {'90%':>9} {'99%':>9} {'mean':>9} | "
      f"{'dB med':>8} {'dc med':>8} | {'cond(eff) med':>13} {'cond(+lam) med':>14}")
edges = list(range(1, 2 * R + 1)) + [int(round(2 * R * 1.5 ** k)) for k in range(1, 30)]
edges = sorted(set(edges)); tot = n[ok].sum()
for lo, hi in zip(edges, edges[1:] + [10 ** 12]):
    m = ok & (n >= lo) & (n < hi)
    if not m.any():
        continue
    x = err[m]
    lab = f"{lo}" if hi == lo + 1 else f"{lo}~{min(hi - 1, int(n.max()))}"
    print(f"{lab:>12} {lo / R:7.2f} {m.sum():9d} {n[m].sum() / tot:7.3f} | {np.median(x):9.2e} {np.quantile(x, .9):9.2e} "
          f"{np.quantile(x, .99):9.2e} {x.mean():9.2e} | {np.median(dB[m]):8.1e} {np.median(dc[m]):8.1e} | "
          f"{np.median(keff[m]):13.2e} {np.median(kfull[m]):14.2e}")
