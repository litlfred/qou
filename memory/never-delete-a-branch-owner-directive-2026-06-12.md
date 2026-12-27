---
$schema: folio-memory/v1
id: never-delete-a-branch-owner-directive-2026-06-12
label: stable
summary: "never delete a branch (owner directive 2026-06-12)"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
No `git push origin --delete`, no auto-delete-on-merge, never offer deletion as
"cleanup". Closed branches keep PR head SHAs and ledger links resolvable, and
`lake-cache/*` orphan branches are **load-bearing infrastructure**.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
