#!/usr/bin/env bash
# Runs a command under a host-memory limit that is applied after partitioning (Fig. 15(c)).
#
#   tools/memlimit_run.sh <limit GiB> <output file> <command ...>
#
# The command runs in a transient systemd user scope (cgroup v2, no root needed). Partitioning reads the whole
# input tensor into memory, so the scope starts without a limit; as soon as HPTucker logs the line
# "Host peak RSS before ALS" (partitioning finished, slot pool allocated), memory.max is set to the limit, which
# from then on covers the decomposition and the OS page cache. Swap is disabled for the scope. The standard
# output of the command goes to <output file>; the limit, the time it was applied, and the peak memory after it
# are appended to the same file as "# cg:" lines.
set -u
gib=$1; out=$2; shift 2
unit="hptmem-$$-$RANDOM"
side="$out.cg"
: > "$out"

watch_limit() {
  local cg="" i applied=0 peak=0 cur ev=""
  for i in $(seq 200); do
    cg=$(systemctl --user show -p ControlGroup --value "$unit.scope" 2>/dev/null)
    [[ -n "$cg" && -d "/sys/fs/cgroup$cg" ]] && break
    sleep 0.1
  done
  cg="/sys/fs/cgroup$cg"
  [[ -f "$cg/memory.max" ]] || { echo "error=no_cgroup" > "$side"; return; }
  echo "cgroup=$cg" > "$side"
  while [[ -f "$cg/memory.current" ]]; do
    if (( applied == 0 )) && grep -qE '^[[:space:]]*- Host peak RSS before ALS' "$out" 2>/dev/null; then
      echo "before_limit_bytes=$(cat "$cg/memory.current" 2>/dev/null)" >> "$side"
      (( gib > 0 )) && echo $(( gib * 1024 * 1024 * 1024 )) > "$cg/memory.max"
      applied=1
      echo "applied=$(date '+%H:%M:%S.%3N') limit_gib=$gib after_limit_bytes=$(cat "$cg/memory.current" 2>/dev/null)" >> "$side"
    fi
    if (( applied )); then
      cur=$(cat "$cg/memory.current" 2>/dev/null) || break
      [[ -n "$cur" ]] && (( cur > peak )) && peak=$cur
      ev=$(tr '\n' ' ' < "$cg/memory.events" 2>/dev/null) || true
    fi
    sleep 0.2
  done
  echo "peak_after_limit_bytes=$peak" >> "$side"
  echo "events=$ev" >> "$side"
}

echo "# memory limit: $gib GiB (applied when the pre-ALS host RSS line is logged)" >> "$out"
watch_limit &
wpid=$!
systemd-run --user --scope -q --unit="$unit" -p MemoryMax=infinity -p MemorySwapMax=0 "$@" >> "$out" 2>&1
rc=$?
wait "$wpid" 2>/dev/null
sed 's/^/# cg: /' "$side" >> "$out" 2>/dev/null
rm -f "$side"
exit $rc
