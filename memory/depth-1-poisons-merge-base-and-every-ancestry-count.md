---
$schema: folio-memory/v1
id: depth-1-poisons-merge-base-and-every-ancestry-count
label: trap
summary: "`--depth=1` poisons `merge-base` and every ancestry count"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Recovering the branch after that reset, I used `git fetch --depth=1`. The repo
stayed shallow (4 grafts) and afterwards `git merge-base HEAD origin/main`
returned **empty**, while `git rev-list --left-right --count` reported `7` vs
`33685` — both meaningless. Substituting an empty merge-base into
`git log -1 $(...)` silently reports `HEAD` instead, which is how the number
looked plausible.

**Rule.** `test -f .git/shallow` before trusting any ancestry command.
`git fetch --unshallow` first. The true counts here were `119` vs `1343`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
