---
$schema: folio-memory/v1
id: witness-staleness-scriptcommitsha-drift-is-not-staleness
label: trap
summary: "witness staleness: `scriptCommitSha` drift is NOT staleness"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Rebase-merge rewrites every branch commit sha, so that field is
stale-on-arrival for any producer committed on a branch, and no branch-side
refresh can fix it — the merge *is* the rewrite. It is informational
provenance only; the enforcement paths already ignore it
(`witness_dependency_drift.py` keys on `scriptHash` alone; `witness.py`
masks it in `_EPHEMERAL_META_FIELDS`). Measured cost of the old wording:
two false positives, zero true positives (bean `qou-wsha`). **Never
mass-refresh it.**

Genuine `scriptHash` drift is weaker but the same waste when the producer is
expensive: it is a **whole-file hash**, so a comment- or docstring-only edit
drifts it while the recomputed payload is byte-identical. Worked case:
`canonical-ordering-dof` drifted `87418d646ff1` → `894cafe018ee` on +21
lines that are **all comment** (bean `qou-zv2l`).

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
