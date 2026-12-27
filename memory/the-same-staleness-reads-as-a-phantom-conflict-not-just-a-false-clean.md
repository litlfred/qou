---
$schema: folio-memory/v1
id: the-same-staleness-reads-as-a-phantom-conflict-not-just-a-false-clean
label: trap
summary: "the same staleness reads as a phantom CONFLICT, not just a false clean"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
2026-09-26, the inverse of the entry above. Rebase-merge rewrites every sha, so a merged branch's leftover ref is **not** an ancestor of `main`: `--is-ancestor` returns FALSE and `merge-tree --write-tree` reports **add/add CONFLICT** on every file it created. Measured on four leftovers — all read NOT-merged with real-looking conflicts, **all four PRs had merged**; one conflicting file's theorem bodies were byte-identical to main's and the whole 26-line "conflict" was docstring. Leftovers are the NORMAL state (deletion is forbidden) and `session-start-coord-sweep.sh` lists exactly them, so this reading is available on every sibling, every session. **Resolve branch → PR state before reading git ancestry as coordination signal:** `GET /pulls?state=all&head=litlfred:<branch>` — `state=open` alone returns `[]` and looks like "no PR ever". Detail + the four shas: [`stale-merged-branch-phantom-conflict.md`](stale-merged-branch-phantom-conflict.md).

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
