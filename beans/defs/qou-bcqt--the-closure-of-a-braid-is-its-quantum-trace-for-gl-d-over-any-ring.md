---
# qou-bcqt
$schema: bean/1.0.0
title: "The closure of a braid is its quantum trace, for the vector representation of gl_d over any commutative ring"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T16:50:00Z
updated_at: 2026-12-27T16:50:00Z
---

`prop:markov-trace-frobenius-selection` cites Turaev for "the closure of a braid is this quantum trace", and `rem:categorical-trace-is-the-markov-trace` cites Reshetikhin-Turaev for the trace on the tensor representation. Lean on main has the parts: `value_braidClosure` (state sum of a braid closure as a weighted trace), `value_sl2Model_braidClosure` (d = 2), `JimboGLEnd.jimboMarkovE` (the weighted trace is a Markov trace for every d) and `markovTrace_unique` (any commutative ring). No page states the theorem.

## Done when

- Lean, over any commutative ring, for every d: the state sum of the closed braid diagram is Tr(K^n rho(beta)), and Tr(K^n rho(x)) is [d]^n times the Markov trace with z = q^d/[d], for every x in the Hecke algebra.
- A theorem page states it and the citing pages link to it.
- An agent other than the author reads and signs here; the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.
