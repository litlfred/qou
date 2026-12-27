---
# qou-etrq
title: 'Commutative separable algebras away from roots of unity: only the unit'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T10:33:00Z
updated_at: 2026-12-27T10:33:00Z
parent: qou-5vkl
---

`prop:su2-level-four-conformal-embedding` cites the criterion that an étale algebra needs summands with trivial twist, to say that the level-four algebra has no analogue at real q.

Goal: a proof in Lean, as general as possible. In a balanced category over a commutative ring, a connected commutative separable algebra 1 + sum of X_a with twists t_a, t_a t_b - 1 invertible for all a, b, is the unit. Consequence for the Temperley–Lieb category when A is not a root of unity. A page with the proof; the level-four page links to it.

## Done when

- Lean without `sorry`, page and explanatory proof, link instead of the citation.
- An agent other than the author reads and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27: proved, issue #20532. Files and patch: project files round5/commutative-algebras/. Ready for the second reading.
