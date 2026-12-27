# Preregistration: where production's extra faces come from

2026-12-27, written before any code. Bean qou-6ldx. Follows
`computations/probes/fractional_face_optimum/` (PR 20918): production's face mass `P` is 17 to
25 % above `LP*`, the best fractional placement with at most three bonds per nucleon and each
face carried at most as far as its weakest bond. That leaves two readings: production's
geometric-mean face weight spends more than three bonds per nucleon, or a face is carried by
less than all three of its bonds. This probe measures each.

## Reading 1: a larger budget

`LP*(b)`: the same programme with `Σ_{e∋v} x_e ≤ b`. Computed exactly (same exact simplex,
certified duals, symmetry reduction where the cluster has symmetry) for
b ∈ {3, 13/4, 7/2, 15/4, 4, 9/2, 5, 6} on ⁸Be, ¹²C, ¹⁶O and ⁴⁰Ca. ²⁰Ne has no symmetry and
takes 25 minutes per solve, so it is solved at b = 4 only. `b*` is the least listed b with
`LP*(b) ≥ P`.

## Reading 2: a face carried by the mean of its bonds

`LP_mean`: budget 3 and `y_f ≤ (x_a + x_b + x_c)/3` in place of `y_f ≤` each bond. The mean is
at least the least bond, so `LP_mean ≥ LP*`. Computed exactly on ⁸Be to ⁴⁰Ca.

## Predictions

- **B1.** `P ≤ LP*(4)` at every nucleus: one extra bond's worth of budget per nucleon covers
  production's faces.
- **B2.** `b* ≤ 7/2` at ⁸Be, ¹²C, ¹⁶O and ⁴⁰Ca.
- **B3.** `P ≤ LP_mean` at every nucleus: with faces carried by the mean of their bonds,
  production's faces fit in the three-bond budget.

A failed prediction is reported as failed. Scope (a): these readings, production's cluster.
