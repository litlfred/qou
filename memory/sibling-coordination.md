---
$schema: folio-memory/v1
id: sibling-coordination
label: stable
summary: "sibling coordination"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
- List active siblings via `list_pull_requests` (open) + `list_branches`
  (recent `claude/*`).
- Post intent **only** on genuinely overlapping PRs — same chapter, same
  Python/Lean file, same domain. 1–3 sentences. Do not post on every sibling
  and do not make noise.
- Proactively comment when a finding on your branch is one a sibling is
  about to step on.

**Measured research-overlap is PERMITTED** (owner relaxation 2026-07-18) for
genuinely *open-outcome* research; **mechanical work is not** (sweeps, sidecar
or witness regeneration, refactors, wiring, migrations — one right answer, one
owner). Test: is the answer *unknown* (may overlap) or merely *not-yet-typed*
(one owner)? State your distinct angle; the second route to land re-scopes to
verify/extend/refute and cites the first.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
