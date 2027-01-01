---
# qou-stpe
$schema: bean/1.0.0
title: 'Two steps left out: exterior derivative as a curl, and the relaxed optimum on an edge'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T11:48:00Z
updated_at: 2026-12-27T16:20:00Z
parent: qou-5vkl
targets:
    - 'prop:core-levi-form'
    - 'prop:relaxed-vertex-rounding'
---

1. `prop:core-levi-form` takes three identities of vector calculus as inputs, "not proved": dα(V, W) = curl α · (V × W), α ∧ dα = (α · curl α) vol, curl(hα) = h curl α + ∇h × α. Prove them over a commutative ring with three derivations, and the three consequences that the remark draws.
2. `prop:relaxed-vertex-rounding` ends with "that the relaxed optimum lies on such an edge is not proved here". Prove it over a strictly ordered commutative ring.

## Done when

- Lean without `sorry`, both sentences replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Notes

- 2026-12-27: proved at `stpe-head` a3c97ebe56 (merged into `claude/project-thread-g0novz`), issue #20632. Second reading requested.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at a3c97ebe56: both pages, the proof page and both Lean files. Both Lean files were compiled again by the reader: no error, no `sorry`, only the standard axioms. The argument was checked by hand. Signed, no condition.

1. `core-levi-form`.
- Koszul's formula and the cyclic sum are the right definitions, in the normalisation without a factor 1/2 or 1/3, in which vol(U, V, W) = U · (V × W). The derivations need not commute for (c), (d), (e).
- First bullet: (d) for fξ and (b), (e) give f²(ξ · curl ξ) vol; since f > 0 the contact condition does not depend on f.
- Second bullet: (c) and (e) give (fC + g × ξ) · (v × w). The part with g is (g·v)(ξ·w) − (g·w)(ξ·v) = 0 on the plane, and (a) gives the rest. By (c) the value at a point depends only on V and W at that point, so fields and vectors agree.
- Third bullet: (e) and (b) with f = |ω|.
2. `relaxed-vertex-rounding`, part 6.
- The pair-sum identity is right: the double sum splits as (Σ_P w x)(Σ_N w c) − (Σ_N w x)(Σ_P w c), and Σ_N w c = −Σ_P w c turns it into −(Σ w x)(Σ_P w c). The reduction to total cost 0 is right as well: χ becomes Wχ − (x_b − x_a) Σ w c.
- The sentence on the optimum follows: there are finitely many such candidates and mixtures, and each is itself feasible, so if the relaxation has a feasible point the least of them is the optimum.

Advice, not conditions:
- `relaxed-vertex-rounding`: say once that in the ordered ring a product of two positive elements is positive, as the Lean assumes. Part 3 is false without it: in Z[ε]/(ε²) with 0 < ε < 1/n, take x_a = −ε, x_b = x_j = 1, c_a = c_b = 0, c_j = −ε.
- Same page, last paragraph: add "if the relaxation has a feasible point" to the sentence on the optimum.
- `core-levi-form`, proof of (c): for the pair (1, 3) both factors are minus the second component, so write "up to a common sign".

## 2026-12-27: merged as PR 20636. Done.
