---
$schema: folio-memory/v1
id: git-stash-is-not-a-baseline
label: trap
summary: "`git stash` is not a baseline"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
**This is an instance of "a 'before' count taken from the tree your own branch
is mutating is not a before count" above**, which already states the general
rule: a before-figure must come from a REVISION, not a path. It is recorded
separately because the mechanism is different and worse — a path-based
enumeration at least *looks* like what it is, whereas `git stash` reads as
though it restores a prior state.

To A/B a change against `origin/main` I ran the harness, `git stash`ed, ran it
again, and reported the second as "main". `git stash` does not undo an
already-made **commit** — the first fix was committed by then, so the "main"
column was the post-fix tree and six of seven rows read `0.00e+00`. It looks
exactly like a clean no-op result.

**Use `git worktree add --detach /tmp/wt origin/main`** and run the harness
there, with the harness's repo root parameterised. Cheap, and it cannot lie
about which tree it ran in.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
