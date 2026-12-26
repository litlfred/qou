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
- [x] The theorem compiles without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statement against the source and signs here.

## Proved, 2026-12-26

Issue 20244. Head 8aebe8f6a5 on main a526fdaa2e; bundle `round5/bundles/bring-3-6.bundle`; sources in `round5/bring-3-6/`. In `QOU/MathlibExt/RiemannHurwitz/BringOsculatingDivisor.lean`: `differential_at_weierstrass` is the first claim, `function_at_weierstrass` the second, `exists_weierstrass_points` says that the points exist. `BringContact.lean` has the orders at a Weierstrass point, `BringPlaneSections.lean` the canonical divisor of the coordinates and the degree argument. `coordinate_divisor_deg` adds the degree `2 g - 2` to `coordinate_divisor`. Axioms: propext, Classical.choice, Quot.sound.

- The curve is its function field `E` over an algebraically closed field of characteristic zero (`IsBring`), and a point is a normalised valuation with the values `[P 0 : ... : P 4]` (`HasPoint`). The source works over the complex numbers.
- `IsDifferentialDivisor x f D`: `D` is the divisor of `f dx`, with `ord dx = ord (x - c) - 1` where `x` has the value `c` and `ord x - 1` at a pole. The theorem also says that `D` is canonical in the Riemann-Roch sense and that the three points are different.
- The source prints two wrong signs in the third coordinate of `P345`; the Lean uses the corrected point (see `MathlibExt/BringOsculatingPlane.lean`).
- `delta, delta'` are any two roots of the quadratic. `P145` and `P'145` are exchanged when `delta, delta'` are, so their order does not matter.
