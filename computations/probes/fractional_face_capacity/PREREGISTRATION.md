# Preregistration: are production's extra faces fractional placements?

Written 2026-12-27 before any code for this probe exists. Bean qou-6ldx. Follows
`computations/probes/face_port_sharing/` (PR 20695): with faces carried only when their
three bonds are occupied and at most three bonds per nucleon (reading R2), no placement,
and so no weighted mixture of placements, carries more than `T_max` faces; production's
face mass exceeds `T_max` by 1.46 to 2.27 times from ⁸Be up.

## The fractional reading

Let a bond carry a fraction `x_e` in `[0, 1]`, with at most three in total at each
nucleon, and a face a fraction `y_f` no larger than any of its three bonds. This is the
linear relaxation of R2. Production's corner share `3 / eff_v`, `eff = max(3, degree)`,
is a uniform fractional placement: it spends exactly the budget at every nucleon of
degree three or more.

## What is computed (exact rationals, plus production's mass as exact cube roots)

For ²H, ⁴He, ⁸Be, ¹²C, ¹⁶O, ²⁰Ne, ⁴⁰Ca on production's cluster:

- `T_max`, the integer optimum (from the previous probe);
- `M_min`: take `x_e = min(3/eff_u, 3/eff_v)` and `y_f` = the least of the three corner
  shares. This is feasible, so it is a lower bound on the fractional optimum;
- `U`: an upper bound on the fractional optimum. At a nucleon `v`, each face through it
  is bounded by the mean of its two bonds at `v`, so the faces through `v` add up to at
  most half of `Σ_e x_e c_v(e)`, where `c_v(e)` counts the faces through both `v` and `e`.
  Under `Σ x_e ≤ 3`, `x_e ≤ 1` that is at most half the sum of the three largest
  `c_v(e)`. Each face has three corners, so `U = (1/3) Σ_v (1/2)·top3_v`;
- `P`: production's face mass, `Σ_f 3 / (eff_u eff_v eff_w)^(1/3)`.

## Predictions

- **F1 (check, by AM–GM, not a test).** `M_min ≤ P`, with equality at ⁴He.
- **F2 (the test).** `P ≤ U` at every nucleus: production's faces fit inside the
  fractional shared-port capacity, so their excess over `T_max` is the gap between whole
  and fractional placements, not extra ports.
- **F3.** `M_min > T_max` at ¹²C, ¹⁶O, ²⁰Ne and ⁴⁰Ca: the uniform fractional placement
  alone already carries more than any whole placement.

## What would count against

`P > U` at any nucleus: production's faces exceed even the fractional capacity. F3
failing would say the uniform share carries no more than whole placements, so the excess
would sit in the geometric-mean rule rather than in fractionality. Either outcome is
scope (a). Nothing is wired.
