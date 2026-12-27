---
$schema: folio-memory/v1
id: long-compute-logging-discipline
label: stable
summary: "long-compute logging discipline"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Any background Python expected to run > 5 min (mass table beyond ⁴He,
A-operator extracts at H_9+, joint-tower SDP, PSLQ basis > 30, anything
calling `markov_peel.tr_M_atomic` with A ≥ 4) launches as:

```sh
python3 -u script.py 2>&1 | tee /tmp/<script>.log
```

`-u` defeats stdout buffering. The script emits progress every ~10 s or ~5%
of work with wall elapsed + ETA. A silent end with 0-byte output inside the
expected window means it crashed — re-launch with stricter logging, do not
silently abandon. Report bottlenecks in the end-of-task summary.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-stable.md` (owner card "Traps and stable facts only")._
