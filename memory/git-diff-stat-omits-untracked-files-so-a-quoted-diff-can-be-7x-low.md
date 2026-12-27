---
$schema: folio-memory/v1
id: git-diff-stat-omits-untracked-files-so-a-quoted-diff-can-be-7x-low
label: trap
summary: "`git diff --stat` omits untracked files, so a quoted diff can be 7x low"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
PR #6510: reported "601 files, +616/−1"; it is **634 files, +4223/−1** — `add -A` staged 33 untracked ones `--stat` never sees. **Quote it STAGED: `git add -A && git diff --cached --shortstat`.** [`diff-stat-omits-untracked.md`](diff-stat-omits-untracked.md)

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
