#!/usr/bin/env bash
# ratchet-shrink-all.sh — lower every drain-only ratchet baseline to the
# current counts, in one pass. Shrink-only: it NEVER raises a baseline.
#
# WHY: baselines drain as work lands, but nobody lowers them, so the next
# regression can hide inside the slack (PR 14016 had to lock in 47 drained
# files by hand). Run this after a drain, review the diff, commit it.
#
# USAGE   scripts/ratchet-shrink-all.sh          # shrink + verify
#         scripts/ratchet-shrink-all.sh --dry    # report only, change nothing
# Exit 0 clean; 1 if a ratchet is red (NEW/GREW) — fix the code, never the baseline.
set -uo pipefail
ROOT=$(git rev-parse --show-toplevel) || exit 2
cd "$ROOT"
DRY=0; [ "${1:-}" = "--dry" ] && DRY=1
RATCHETS=(pre-transcription-audit.py local-classical-ratchet.py matrix-use-ratchet.py)
rc=0
for r in "${RATCHETS[@]}"; do
  echo "== $r"
  if ! python3 "scripts/$r" --check >/tmp/ratchet-check.$$ 2>&1; then
    tail -3 /tmp/ratchet-check.$$
    echo "   RED: new/grew entries; not shrinking this one (fix the code)."; rc=1; continue
  fi
  tail -1 /tmp/ratchet-check.$$
  [ $DRY -eq 1 ] || python3 "scripts/$r" --shrink 2>&1 | tail -1
done
rm -f /tmp/ratchet-check.$$
# Guard: a baseline diff must only remove content.
if [ $DRY -eq 0 ]; then
  bad=$(git diff --numstat -- 'docs/audits/*baseline*.json' 'scripts/*baseline*.json' | awk '$1>$2{print $3}')
  if [ -n "$bad" ]; then echo "BASELINE GREW (refusing): $bad"; git checkout -- $bad; rc=1; fi
  git diff --stat | tail -3
fi
exit $rc
