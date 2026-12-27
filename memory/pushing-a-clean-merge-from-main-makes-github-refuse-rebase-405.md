---
$schema: folio-memory/v1
id: pushing-a-clean-merge-from-main-makes-github-refuse-rebase-405
label: trap
summary: "pushing a clean merge-from-main makes GitHub refuse \"rebase\" (405)"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Verify a clean PR against main LOCALLY and do not push the merge commit: once a merge commit is on the head, GitHub answers `405 This branch can't be rebased` (or `rebaseable: false`) and only the merge-commit method remains. Push the merge only when there is a real conflict, and say in the PR comment why it went in as a merge commit. Measured on #7583 / #7734, 2026-10-12. **A 405 can also come with NO merge commit**: #8804 (2026-11-22) was linear, directly on main, 118 commits, `mergeable_state: clean`, and still 405. Cause unmeasured (size is a candidate). Merge-commit fallback is lossless; never squash.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
