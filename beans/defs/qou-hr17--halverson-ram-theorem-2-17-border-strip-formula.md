---
# qou-hr17
$schema: bean/1.0.0
title: 'Halverson–Ram Theorem 2.17: the scalar of a skew shape as a product over border strips'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T23:05:00Z
updated_at: 2026-12-26T23:05:00Z
parent: qou-pcit
---

Follow-up to qou-hr15. Cited: `9511222v1#theorem:2.17`. Claimed by "Prove cited information and knot results in Lean". Issue 20216 names Theorem 2.15 only; this gets its own issue with its pull request.

## Plan
1. For every skew shape, the sum over the standard fillings of `1/(X(L1) - z) * prod 1/(X(L(i+1)) - X(L i))` is a product over the boxes, with a factor that depends only on the box above, the box to the left and the box to the north-west. Proof: remove the first box; the residues agree box by box, and the sum over the first box is a partial fraction.
2. `z = 0` gives the case `k = 0`; for `k > 0` the sum of `X_a^m / prod (X_a - X_s)` is a complete homogeneous function.
3. A 2 x 2 block gives the factor 0. Without one, count components, rows and columns through the end box of each strip.

The formula was checked with exact rational numbers on 10 skew shapes and `k = 0, …, 4` (50 cases): `round5/halverson-ram/check_2_17.py`.

## Done when
- [ ] The theorem compiles without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statement against the source and signs here.
