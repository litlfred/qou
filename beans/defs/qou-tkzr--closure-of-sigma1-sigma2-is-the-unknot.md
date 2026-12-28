---
# qou-tkzr
$schema: bean/1.0.0
title: "The closure of sigma_1 sigma_2 is the unknot T(3,1), not the trefoil"
status: completed
type: bug
priority: normal
tags:
    - correction
    - stabilization
created_at: 2026-12-28T01:58:00Z
updated_at: 2026-12-28T01:58:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21126. The remark rem:torus-knot-zero-volume-via-reeb said that the trajectory of sigma_1 sigma_2 completes a trefoil. Owner card tap 2026-12-28 01:57Z: "Correct, merge when checks pass".

## Done when
- [x] Text corrected, and the zero-volume statement linked to prop:torus-link-simplicial-volume-zero. Head 5be58474c9ce107ac2434e8e109fa8dcb451b083, on top of PR 21114.
- [ ] Second reading (signed 2026-12-28, on one clause); merged after PR 21114.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 5be58474c9. The new sentences are correct. With T(n,k) the closure of (σ₁⋯σₙ₋₁)ᵏ, as in `prop:torus-link-simplicial-volume-zero`, the closure of σ₁σ₂ is T(3,1), the unknot, and that of (σ₁σ₂)² is T(3,2), the trefoil. The word σ₂σ₁ is conjugate to σ₁σ₂, so it has the same closure. The linked proposition covers every integer k, so it covers T(3,1).

**Clause.** The next paragraph says of any torus knot that its complement "supports no hyperbolic structure". Now that the page names the unknot, this is false for its own example: the complement of the unknot is an open solid torus, and that is the quotient of hyperbolic space by one loxodromic isometry, a complete hyperbolic manifold of infinite volume. Proposed: "It supports no complete hyperbolic structure of finite volume, and its volume is zero, ...". This holds for every torus knot, the unknot included.

Remark, no change needed: `thm:torus-knot-kashaev-invariants` is for 1 < s < t. For the unknot the normalised coloured Jones polynomials are all 1, so the statement on the growth holds there too.

**Clause settled, read at f6b39a0a55.** The page has the proposed words "no complete hyperbolic structure of finite volume".

2026-12-28: merged, PR #21131.
