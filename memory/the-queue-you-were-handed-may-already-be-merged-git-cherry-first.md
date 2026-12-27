---
$schema: folio-memory/v1
id: the-queue-you-were-handed-may-already-be-merged-git-cherry-first
label: trap
summary: "the queue you were handed may ALREADY be merged; `git cherry` FIRST"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
2026-09-07: four PRs "measured CLEAN by `merge-tree`" were already rebase-merged (`merge-tree --write-tree` is vacuous for an applied patch). Before any checkout/rebase/push: `git fetch origin refs/pull/N/head:refs/remotes/pr/N`, then `git cherry origin/main pr/N` (`-` = upstream) and `scripts/verify-merge-replay.py --branch pr/N --merged origin/main`. A rebase that skips everything and leaves HEAD == `origin/main` is the same signal — stop. I force-pushed a merged branch to main's tip once and had to restore it.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
