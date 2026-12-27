---
# qou-dlzr
$schema: bean/1.0.0
title: "prop:descended-level-zero in Lean: the regularised colour sums vanish at every jet level, for knots and links"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T19:51:48Z
updated_at: 2026-12-27T19:51:48Z
---

The Lean reference of `prop:descended-level-zero` proves only the pairing identity (even sums regularise to -f(0)/2). The page treats A and A ⊗ A; level n needs the tensor power 2^n, and "each component of a link is treated the same way" is not argued. Claimed by the thread "Prove cited information and knot results in Lean" (R5-N7).

Plan: the regularisation as a linear functional on Laurent polynomials in x = q^{N/2}; the channel sum of any tensor power keeps the term odd; so [N] times it is even and vanishes at N = 0. For knots the coefficients are those of `habiro_theorem`; for a component of a link, with the other colours fixed, Newton interpolation gives the expansion over a ring where 1 - q^{m/2} is invertible for m != 0.

## Done when
- [x] Lean.
- [ ] Page (written); second reading; owner card.

2026-12-27: `habiro_transients` compiled, standard axioms. Head 61a6205564 on claude/project-thread-g0novz, issue #20989, stacked on PR #20990. Finding on the page: in this evaluation both sides of the display are 0, for every function of the colour. Card and second reading asked.
