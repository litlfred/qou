---
# qou-1fyi
$schema: bean/1.0.0
title: Prove Leitner Prop 2.2.5 in Lean (prop_2_2_5, transport along f = id - lambda*phi)
status: completed
type: task
priority: normal
created_at: 2026-12-12T02:50:02Z
updated_at: 2026-12-26T11:34:29Z
parent: qou-rtxm
---

Demoted to conj:cohomologous in PR 13708 because the Lean proof is sorry (Pending.lean:28-33). Needs inverse of f mod lambda^(n+1) and transported coefficient maps. Narrative proof (erratum E2.9) is standard.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (evening): transport of a deformation along 1 - lambda phi, over any commutative ring, through sequences with the shift operator.


## 2026-12-22, backlog lane 2 (evening)

Proved in Lean: Leitner2005/Thesis/Transport.lean, prop_2_2_5 (every order n up to infinity, 2 invertible, alternating bracket) from Transport.exists_deformation_iff (any commutative ring: cohomologous infinitesimals lift to the same orders). Axioms propext, Classical.choice, Quot.sound; the sorry in Pending.lean is gone. The block is a proposition again, as the 2026-12-12 ruling asks once the Lean proof exists, with a written proof block. On branch lane2-markov-weights, stays in progress until merged.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). `Leitner2005.Thesis.prop_2_2_5` is proved on main (Transport.lean) and is the block's lean.ref, leanok. Closed.

## 2026-12-26 closed (stale-bean sweep, thread "Finish misc Lean and guard PRs")

The work is already on main: 2a05c3a45d: Leitner2005/Thesis/Transport.lean proves Prop 2.2.5 sorry-free; Pending.lean now says none pending. (Re-check only: the bean was already closed on the current mount.)
