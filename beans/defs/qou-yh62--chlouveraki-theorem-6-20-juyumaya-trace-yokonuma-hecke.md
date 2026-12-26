---
# qou-yh62
$schema: bean/1.0.0
title: 'Chlouveraki HDR Theorem 6.20: the unique Markov trace on the Yokonuma-Hecke algebras'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T06:50:00Z
updated_at: 2026-12-24T13:18:09Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id `hdr#theorem:6.20`, cited in
`wenzl-bridge-applicability-qou.lean`. Statement: for parameters z, x_1, ..., x_{d-1} there is a unique linear trace on
the union of the Yokonuma-Hecke algebras Y_{d,n}(q) with tr(1) = 1, tr(a g_n) = z tr(a), tr(a t_{n+1}^k) = x_k tr(a).
Target: any commutative ring in which d is invertible. No paper text, no scored value.

## Done when

- [ ] The algebras are defined by the source's presentation, and existence and uniqueness are proved
- [ ] No sorry, standard axioms only, ratchets clean, merged

## Progress 2026-12-24 07:30Z

PR #18774, head 00346e0f86, handed to the merge steward. `YokonumaMarkov.chlouveraki_theorem_6_20` holds over any commutative
ring R with values in any commutative R-algebra; d does not have to be invertible (quadratic relation g^2 = b + c E g).
Axioms: propext, Classical.choice, Quot.sound. 14 ratchets clean. Close when the PR merges.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged PR #18774 (`7ab6766599`, merged 2026-12-24T12:59:38Z): `YokonumaMarkov.chlouveraki_theorem_6_20` landed on `origin/main`.
