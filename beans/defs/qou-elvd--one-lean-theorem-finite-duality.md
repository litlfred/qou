---
# qou-elvd
$schema: bean/1.0.0
title: "One Lean theorem stating every item: seven pages (Lagrangian dual, linear programming duality, cascades, vertex rounding, complex-volume sign)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T03:50:00Z
updated_at: 2026-12-28T07:55:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21157. Pages lagrangian-dual-function, lagrangian-dual-ray-cells, cascade-termination-light-cone, lp-duality-ordered-ring, lp-strong-duality, relaxed-vertex-rounding, complex-volume-sign-placement.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over an ordered commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 4fb7cd95bb); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 4fb7cd95bb: the seven pages against their theorems, with the definitions used. The seven files and the files that import them compile; axioms propext, Classical.choice, Quot.sound. Signed without a clause.

- Ordered-ring duality: `∀ r > 0, ∃ r', r' * r = 1` says that positive elements are invertible, and such an r' is positive because r' r = 1 > 0. "Exactly one is positive and the other is 0" is the disjunction 0 < u ∧ v = 0 or u = 0 ∧ 0 < v, for both families of slacks. Optimality of x and λ is stated against all feasible points. For a feasible and bounded primal the last conjunct gives a feasible dual, and the first then gives both optima with equal values, as the page says. Denominator one in the hypotheses of item 3 loses nothing, since a point with positive denominator can be divided by it.
- Dual function: the unique active index on a cell is right, from the strict inequalities.
- Cascades: the strict order in item 6 is any strict order on the finite set.

**Signature holds at 4b6f679dcb.** The pages and Lean files of this work are the same as at 4fb7cd95bb.
- Merged, PR #21192.
