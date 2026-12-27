---
$schema: folio-memory/v1
id: a-behind-count-on-a-shallow-clone-is-not-a-main-advance-count-qou-lww5
label: trap
summary: "a behind-count on a shallow clone is not a main-advance count (`qou-lww5`)"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Measured 2026-09-08. A branch cut from `origin/main` at 03:20 reported, 112
minutes later, "Origin/main is ahead by: 37121 commit(s)". That is months of
history, not a 112-minute advance. It looks like a force-push or a history
rewrite on `main`. It is neither. Agent clones here are shallow, and as each
`git fetch` deepens the history, `git rev-list --left-right --count
origin/main...HEAD` starts counting every merged side-branch commit it can newly
reach.

Tell the two cases apart before reacting, in seconds:

```sh
git merge-base --is-ancestor $(git rev-parse HEAD^) origin/main   # succeeds => no rewrite
[ -f .git/shallow ] && wc -l < .git/shallow                       # shallow, and how many cut points
git rev-list --count --first-parent BASE..origin/main             # the advance you actually wanted
```

`scripts/session-start-coord-sweep.sh` prints the raw figure at session start, so
this is the first number many agents read. Do not rebase in a panic or report a
rewrite on the strength of it. Changing what the sweep prints is not done here;
it is a script change and stays in `qou-lww5`.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/agent-ops-traps.md` (owner card "Traps and stable facts only")._
