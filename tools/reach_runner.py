#!/usr/bin/env python3
"""Runs CFT+TC (cuFastTuckerPlusTC) during the time HPTucker takes for 30 iterations (Fig. 11).

  reach_runner.py --exe EXE --dataset NAME --order N --input X.tns --hp-time T --out DIR

  hp-time T: cumulative time of the 30 iterations of HPTucker (J_n = 16) on the same tensor
  J = R = 16 (the public code of CFT+TC fixes both to 16).
  Stops    : the cumulative update time reaches T (DONE); 12,000 s since the start (TO); the program exits by itself
             (RE / GOOM). If RMSE becomes NaN or inf, the run is repeated with the learning rates divided by 10.
  Learning rates: those of the public implementation's run script (0.001 0.05 0.01 0.001 0.05 0.01).
  Fit      : 1 - (training RMSE) / data_norm, data_norm = sqrt(sum x^2 / nnz) as printed by the program.
  Time     : the cumulative update time reported by the program.
Output: DIR/summary.tsv (one line per tensor), DIR/<dataset>_try<k>.log and DIR/<dataset>_try<k>.trace.tsv.
"""
import argparse
import math
import os
import signal
import subprocess
import sys
import time

LIMIT_S = 12000
RANK = 16
MAX_RETRIES = 3
COLS = ["dataset", "status", "tries", "lr", "epochs", "best_fit", "fit_at_stop", "t_update_s",
        "t_eval_s", "proc_wall_s", "data_norm", "note", "date", "hp_time_s"]


def fnum(x):
    try:
        return float(x)
    except ValueError:
        return float("nan")


def run_once(exe, order, train, test, scale, logp, tracep, hp_time):
    a = 0.001 * scale
    argv = [exe, train, test, str(RANK), str(order), str(RANK), "100000000",
            repr(a), "0.05", "0.01", repr(a), "0.05", "0.01"]
    lr = f"alpha_a=alpha_b={a:g}"
    t0 = time.time()
    with open(logp, "w") as log, open(tracep, "w") as tr:
        log.write(f"# cmd: {' '.join(argv)}\n# {lr}  hp_time={hp_time}  start: {time.strftime('%Y-%m-%d %H:%M:%S')}\n")
        log.flush()
        tr.write("epoch\ttrain_rmse\tfit\tt_update_s\tt_eval_s\n")
        p = subprocess.Popen(["stdbuf", "-oL"] + argv, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                             text=True, errors="replace", start_new_session=True)
        os.set_blocking(p.stdout.fileno(), False)
        norm, t_first, best = None, None, []
        res = {"status": None, "epochs": 0, "best_fit": None, "fit_at_stop": None, "t_update": None, "t_eval": None,
               "norm": None, "lr": lr, "note": ""}
        buf, tail = "", []

        def stop(status):
            res["status"] = status
            try:
                os.killpg(p.pid, signal.SIGTERM)
                time.sleep(2)
                os.killpg(p.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass

        while res["status"] is None:
            if time.time() - t0 >= LIMIT_S:
                stop("TO")
                break
            try:
                chunk = p.stdout.read()
            except (BlockingIOError, TypeError):
                chunk = None
            if not chunk:
                if p.poll() is not None:
                    break
                time.sleep(0.05)
                continue
            buf += chunk
            while "\n" in buf:
                line, buf = buf.split("\n", 1)
                log.write(line + "\n")
                tail = (tail + [line])[-30:]
                f = line.split("\t")
                if line.startswith("data_norm:") or "\tdata_norm:\t" in line:
                    norm = fnum(f[f.index("data_norm:") + 1])
                    res["norm"] = norm
                    continue
                if line.startswith("initial:") or line.startswith("iteration\t"):
                    t_first = time.time()      # the first iteration starts here
                    continue
                if not f[0].isdigit() or norm is None or len(f) < 9:
                    continue
                rmse, t_up, t_ev = fnum(f[1]), fnum(f[8]), time.time() - (t_first or t0)
                ep = int(f[0]) + 1
                fit = 1.0 - rmse / norm if norm > 0 else float("nan")
                tr.write(f"{ep}\t{rmse}\t{fit:.6f}\t{t_up:.6f}\t{t_ev:.6f}\n")
                res.update(epochs=ep, fit_at_stop=fit, t_update=t_up, t_eval=t_ev)
                if not math.isfinite(rmse):
                    stop("NAN")
                    break
                best.append(max(best[-1], fit) if best else fit)
                res["best_fit"] = best[-1]
                if t_up >= hp_time:
                    stop("DONE")
                    break
            log.flush()
        if res["status"] is None:              # the program exited by itself
            p.wait()
            txt = "\n".join(tail).lower()
            res["status"] = "GOOM" if ("out of memory" in txt or "memoryallocation" in txt) else "RE"
            res["note"] = f"rc={p.returncode}; " + (tail[-1][:120].replace("\t", " ") if tail else "no output")
        else:
            p.wait()
        res["wall"] = time.time() - t0
        log.write(f"# end: {time.strftime('%Y-%m-%d %H:%M:%S')} status={res['status']} wall={res['wall']:.0f}s\n")
    return res


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--exe", required=True)
    ap.add_argument("--dataset", required=True)
    ap.add_argument("--order", required=True, type=int)
    ap.add_argument("--input", required=True)
    ap.add_argument("--hp-time", required=True, type=float)
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    # The program requires a test file; only the training RMSE is used, so its content does not matter.
    test = os.path.join(a.out, a.dataset + ".test")
    if not os.path.exists(test):
        with open(a.input) as src, open(test, "w") as dst:
            for i, ln in enumerate(src):
                if i >= 10000:
                    break
                dst.write(ln)
    scale, tries, res = 1.0, 0, None
    while True:
        tries += 1
        base = os.path.join(a.out, f"{a.dataset}_try{tries}")
        print(f">> {time.strftime('%m-%d %H:%M:%S')}  {a.dataset} try {tries} (learning-rate scale {scale:g}) "
              f"until {a.hp_time:.1f}s", flush=True)
        res = run_once(a.exe, a.order, a.input, test, scale, base + ".log", base + ".trace.tsv", a.hp_time)
        print(f"   [{res['status']}] epochs={res['epochs']} best_fit={res['best_fit']} t_update={res['t_update']} "
              f"wall={res['wall']:.0f}s {res['note']}", flush=True)
        if res["status"] == "NAN" and tries <= MAX_RETRIES:
            scale *= 0.1
            continue
        break
    g = lambda v, fmt: "NA" if v is None else format(v, fmt)
    row = [a.dataset, res["status"], str(tries), res["lr"], str(res["epochs"]),
           g(res["best_fit"], ".6f"), g(res["fit_at_stop"], ".6f"), g(res["t_update"], ".3f"), g(res["t_eval"], ".3f"),
           f"{res['wall']:.0f}", g(res["norm"], ".6f"), res["note"], time.strftime("%Y-%m-%d %H:%M:%S"),
           f"{a.hp_time:.3f}"]
    summ = os.path.join(a.out, "summary.tsv")
    new = not os.path.exists(summ)
    with open(summ, "a") as f:
        if new:
            f.write("\t".join(COLS) + "\n")
        f.write("\t".join(row) + "\n")


if __name__ == "__main__":
    sys.exit(main())
