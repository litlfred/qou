---
$schema: folio-memory/v1
id: a-commit-timestamp-is-not-a-compute-timestamp
label: trap
summary: "a commit timestamp is not a compute timestamp"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
In the same
investigation I argued from `2c68d7f34a` "landing 19:24:58Z" that the value was
"already computed from post-convention-D inputs". The witness *inside* that
commit has `computedAt 2026-08-09T00:41` — 42.7 h earlier, and a day and a half
*before* the commit I was ordering it against. Read `computedAt`, never `%ad`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
