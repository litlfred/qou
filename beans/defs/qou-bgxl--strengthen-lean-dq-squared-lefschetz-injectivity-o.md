---
# qou-bgxl
$schema: bean/1.0.0
title: 'Strengthen Lean: dq-squared — Lefschetz injectivity of dTheta wedge in low degree'
status: completed
type: task
tags:
    - lean
created_at: 2026-12-08T00:26:45Z
updated_at: 2026-12-22T11:05:28Z
parent: qou-u3jb
---

dq_squared_operator_converse takes injectivity of wedging with dΘ on 𝓛_ξα as a hypothesis. Formalise the Lefschetz property of the symplectic form dΘ on the horizontal distribution H (wedging with dΘ is injective on horizontal forms of degree < ½ rank H) and derive the degree-bounded converse of prop:dq-squared from it; cite huybrechts2005-complex-geometry.

## 2026-12-22T11:05Z thread "Drain the exposition backlog lane"

Proof route found (not yet in Lean; no literature check done). Elementary, by induction on n, with no sl2 or Kähler identities.

Claim P(n): for the standard form w = sum e_i f_i on a free module of rank 2n over a commutative ring R in which 1, ..., n are non-zero-divisors on the exterior algebra (any Q-algebra will do), wedging with w^j is injective on degree k whenever k + j <= n. The case j = 1 is the hypothesis `dq_squared_operator_converse` needs, for k < n.

Step n-1 to n: write w = w' + ef and alpha = a + b e + c f + d ef, with a, b, c, d over the smaller module in degrees k, k-1, k-1, k-2. Since (ef)^2 = 0, w^j = w'^j + j w'^(j-1) ef. Then w^j alpha = 0 gives
- w'^j b = w'^j c = 0, so b = c = 0 by P(n-1), as (k-1) + j <= n-1;
- w'^j a = 0 and w'^j d + j w'^(j-1) a = 0. Multiplying the second by w' gives w'^(j+1) d = 0, so d = 0, as (k-2) + (j+1) <= n-1;
- then j w'^(j-1) a = 0, so a = 0, as k + (j-1) <= n-1.

The condition on the characteristic is needed: for n = 3 and k = 2, w wedge w = 2 (...) vanishes in characteristic 2 while w does not.

What Lean still needs: the splitting of `ExteriorAlgebra R (M x R x R)` into four copies of `ExteriorAlgebra R M`, and a Darboux basis for dTheta on H (a hypothesis over a general ring).

## 2026-12-22T12:30Z claimed (thread "Work the backlog, lane 1 of 3")
Shorter route: only the relation [Λ, L] = n − degree is needed, with Λ built from contractions, so no splitting of the exterior algebra.

Proved: `MathlibExt.SymplecticLefschetz.Darboux.omega_pow_mul_injective` and `QOU.dq_squared_operator_converse_of_degree` (standard axioms). Patch lane1-lefschetz.patch in project files; waits for the owner card.

## 2026-12-22 closed
PR #17299 merged into main.
