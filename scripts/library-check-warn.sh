#!/usr/bin/env bash
# Library completeness (check:l1-complete) as a QA warning, never a publish gate.
# Owner, 2026-12-19 01:59Z: "Biblio is not supposed to be merge gate. Only qa".
# The site build runs `check:l1-complete` before its own pre steps
# (cat-harness-tools build-instance-site.ts LIBRARY_GATE); the checkout's own
# package script wins over the platform's, so this wrapper runs the platform
# check, reports what it finds, and lets the build continue.
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
bun run "$ROOT/cat-harness-tools/scripts/check-l1-complete.ts" "$@"; rc=$?
if [ $rc -ne 0 ]; then
  echo "::warning::check:l1-complete exited $rc: library records are reported as QA findings, not a publish gate"
fi
exit 0
