---
# qou-br36
$schema: bean/1.0.0
title: 'Bring''s curve, Proposition 3.6 in full: the differential and the function on the function field'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T22:44:00Z
updated_at: 2026-12-26T22:44:00Z
parent: qou-pcit
---

Follow-up to qou-brw5. Cited: `s40879-023-00706-0#proposition:3.6`. Lean has the points `P₃₄₅`, `P'₃₄₅` and the osculating plane (`MathlibExt/BringOsculatingPlane.lean`), marked "part; missing: the holomorphic differential and the meromorphic function as divisors on the function field of the curve". Claimed by "Prove cited information and knot results in Lean".

## Plan
1. A linear form in the coordinates, not zero on the curve, has a canonical divisor of degree 6, counted from the least order of the coordinates.
2. At a Weierstrass point `[1 : 1 : α : β : γ]` the equations of the curve give order at least 2 for the coordinates `α, β, γ` and for the sum of the two equal ones. So the osculating plane has order at least 4, and each tritangent plane order at least 2 at its three points.
3. Degree 6 gives equality: `4 W + P + P'` for the osculating plane, `2 (W + W' + W'')` for the tritangent plane. The function is the product of two osculating planes over the square of the tritangent plane.
4. The differential: the plane over a coordinate function, times the differential of a function `x`.

## Done when
- [ ] The theorem compiles without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statement against the source and signs here.
