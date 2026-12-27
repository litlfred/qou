---
$schema: folio-memory/v1
id: four-detector-blind-spots-seen-2026-10-13-none-fixed-owner-gated
label: trap
summary: "four detector blind spots seen 2026-10-13 (none fixed; owner-gated)"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
- `mpf_import_time_dps_audit`: a probe that `exec()`s another probe's prelude inherits
  its `mp.dps = 25`; the AST pass cannot see it (deltalambda `rev_e_infinity_xbot_*`).
- `codata_truncation_audit`: a literal split across two ADJACENT string literals is
  read as its first piece only -> a full 70-digit pin reported "TRUNCATED"
  (`intra_ordering_value_fingerprint_audit.py:87`).
- `codata_corpus_literal_scan` counts the literal TEXT of an f-string inside `print()`
  as a CODE site (e.g. `"CODATA 1/a = 137.035999084"`); its own footer says it is
  "NOT a gate by default", yet the runner passes `--strict`.
- raw-float64 timing carve-out is a substring test on `dur`/`elapsed`: `wall_seconds`
  is read as payload. Rename at the producer to a declared key (`elapsed_seconds`);
  do NOT widen the mask (`qou-ywee`).

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
