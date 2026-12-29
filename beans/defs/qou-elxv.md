# qou-elxv
$schema: bean/1.0.0
title: "Braiding on two copies of the 2-dimensional representation"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T01:43:00Z
updated_at: 2026-12-29T01:43:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21470

Pages: braid-group-su2.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (read 2026-12-29 at 6cee37fd759a, one clause open); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 6cee37fd759a: `ex:braid-group-su2` against `spin_half_braiding_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

Agree: the matrix, the two corrected eigenvectors, the Hecke relation, the action of `B_n` through the Hecke algebra, the splitting. That the
splitting needs `[2]` to be a unit is right, and the vector `e_1 (x) e_2` shows it (`isUnit_of_split`). The action of `E` and `F` on the four vectors is
right, so over a field with `q^2 != -1` the 3-dimensional part is simple; `W` is a subspace there, not assumed stable under `K`, which is more.

Clause 1. The page says that on two strands a braid acts as `a + b sigma` with `a, b` polynomials in `q` and `q^-1`. Item 3 gives `a, b` in the base ring
only. For `V = C^2` and a number `q` that is weaker, and the case of Laurent polynomials does not give it without a change of ring. Please put
`a, b` in `Algebra.adjoin Z {q, qi}`: the elements `a + b sigma` with such coefficients are closed under products and contain `sigma` and its inverse.
