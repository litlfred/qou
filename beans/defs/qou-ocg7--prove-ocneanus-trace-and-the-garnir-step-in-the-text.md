---
# qou-ocg7
$schema: bean/1.0.0
title: Prove Ocneanu's trace and the Garnir step in the text, with whole-statement Lean (#17995)
status: completed
type: task
priority: normal
parent: qou-59vq
created_at: 2026-12-23T05:00:00Z
updated_at: 2026-12-23T08:55:00Z
---

Issue #17995, branch `claude/ocneanu-and-garnir`, on top of `claude/knotted-closure-detection` (qou-kdt6). Closes the two leftovers listed on qou-kdt6.

- `prop:markov-trace-recursive-reducer`: existence for every z proved by an explicit trace; the algorithm names a reduced word with the top letter once; Lean `markov_trace_recursive_reducer`.
- `prop:markov-trace-hecke-functional`: rests on the block above; the knot factor exists, is unique and central, with no splitting; Lean `Canonical.markov_trace_hecke_functional_whole`.
- `prop:markov-trace-gram-determinant` part (1) rests on the same construction.
- `thm:murphy-basis`: Garnir relation, rewriting and termination, and the double-coset step written out.

## Done when

The pull request is merged (needs the owner's card).

Merged in PR #18064 (8c1b1f821e), 2026-12-23.
