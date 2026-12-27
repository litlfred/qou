---
$schema: folio-memory/v1
id: a-2-3-second-multi-job-failure-is-billing-not-code
label: trap
summary: "a 2–3 second multi-job failure is billing, not code"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
All failing jobs finish in ≤ 5 s on one `started_at` with no error log; local
reproduction passes. Never diagnose as code or push retrigger commits; document
`[skip-ci: GitHub Actions billing; local validate exit 0]` (PR #1435; `AGENTS.md`).

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
