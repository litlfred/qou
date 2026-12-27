---
$schema: folio-memory/v1
id: a-background-run-that-dies-mid-way-still-returns-exit-0-through-tee
label: trap
summary: "a background run that dies mid-way still returns exit 0 through `tee`"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`python3 -u probe.py 2>&1 | tee log` reports tee's exit code. Read the log for
the traceback; the harness notification said "completed (exit code 0)" for a
run that had raised.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/exact-series-route.md` (owner card "Traps and stable facts only")._
