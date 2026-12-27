---
$schema: folio-memory/v1
id: merge-method
label: stable
summary: "merge method"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
**Rebase** by default (`merge_method: "rebase"`): per-cluster commits kept,
`git bisect` meaningful, no merge-commit noise. **Never squash** without explicit
per-PR owner permission — clean a noisy branch with `git rebase -i` instead. A
merge commit only for a sub-merge of merged siblings. Overrides skill advice.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
