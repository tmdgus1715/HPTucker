#!/usr/bin/env python3
"""Runs a command, copies its output to a file, and stops it once a line matches a pattern (Fig. 1).

  run_until.py <output file> <pattern|-> <stop command|-> -- <command ...>

The comparison methods have no option to run exactly two iterations, so they are stopped as soon as the second
iteration has finished. Under Nsight Systems, the stop command is "nsys stop --session=<name>" (sending SIGTERM to
the application loses the CUDA trace); with "-", the process group receives SIGTERM. With pattern "-", the command
runs to its end.
"""
import os
import re
import signal
import subprocess
import sys
import time

out, pat, stop = sys.argv[1], sys.argv[2], sys.argv[3]
cmd = sys.argv[sys.argv.index("--") + 1:]
rx = None if pat == "-" else re.compile(pat)
with open(out, "w") as f:
    p = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace",
                         start_new_session=True)
    for line in p.stdout:
        f.write(line)
        f.flush()
        if rx and rx.search(line):
            f.write(f"# stopped after: {line.strip()}\n")
            if stop == "-":
                os.killpg(p.pid, signal.SIGTERM)
            else:
                subprocess.run(stop, shell=True)
            rx = None
    rc = p.wait()
    f.write(f"# end: {time.strftime('%Y-%m-%d %H:%M:%S')} rc={rc}\n")
