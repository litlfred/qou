---
$schema: folio-memory/v1
id: the-merge-endpoint-500s-every-time-on-a-rebase-merge-of-a-branch-that
label: trap
summary: "the merge endpoint 500s every time on a rebase-merge of a branch that carries merge commits (`qou-md01`)"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Measured 2026-09-13 on #7255. `merge_pull_request` with `merge_method: "rebase"`
returned `500 []` twice, about 15 minutes apart, on a PR that was otherwise
`mergeable_state: "clean"`. After each attempt, `git merge-base --is-ancestor
HEAD origin/main` was false, so nothing landed. The branch carried 6 merge-ups
of `origin/main` in 20 commits, and GitHub's rebase-merge cannot replay a merge
commit.

This is not the retryable 5xx of `qou-4w5b` (PR create or update with a long
body, which is intermittent and clears with a shorter body). Tell them apart by
reproducibility: this one is identical on every try, so a verbatim retry only
burns calls. The response is to change the history or the method:

- linearise the branch (`git rebase origin/main` dropped the 6 merge-ups with
  zero conflicts there, and the tree was byte-identical to the merge result),
  then rebase-merge; or
- use `merge_method: "merge"` and say so in the PR, as the 405 entry in
  `MEMORY.md` already advises.

Both still need the owner's merge permission. Neither is a squash.

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/agent-ops-traps.md` (owner card "Traps and stable facts only")._
