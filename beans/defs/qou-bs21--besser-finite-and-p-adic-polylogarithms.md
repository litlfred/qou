---
# qou-bs21
title: 'Besser math/0006051 Proposition 2.1 and Corollary 2.2: p-adic polylogarithms reduce to finite polylogarithms'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T08:55:00Z
updated_at: 2026-12-24T08:55:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids
`arxiv-math-0006051v1#proposition:2.1` and `arxiv-math-0006051v1#corollary:2.2`, both cited by
`quantum-observable-universes/q-dilog-three-contexts.md`.

Plan: Coleman's Li_n enters through its two defining properties, the power series on the open unit disc and a rigid
analytic Li_n(z) - Li_n(z^p)/p^n (a power series in 1/(1-z) with coefficients tending to zero). Comparing coefficients
modulo p^m gives the formula with the measure mu_z, so Coleman's formula is proved too, not assumed. No scored value uses
the results.

## Done when

- [ ] Proposition 2.1: values in W, and the reduction (1-z^p)^{-1} li_n(z)
- [ ] Corollary 2.2: roots of unity
- [ ] W = the Witt vectors as an instance
- [ ] No sorry, standard axioms only, ratchets clean, merged
