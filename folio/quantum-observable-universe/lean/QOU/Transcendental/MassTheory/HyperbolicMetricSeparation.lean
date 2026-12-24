import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.DHEqZeroCoord

/-
# HyperbolicMetricSeparation.lean (T2, WALL / metric axiom) — the HORIZONTAL half
# of separation, so that `dH` is a CERTIFIED metric.

`HyperbolicMetric` proves the *vertical* half of separation unconditionally
(`dH_eq_zero_height`: `dH x y = 0 → y₂ = x₂`, via the FTC applied to `log z`).
This file closes the *horizontal* half (bean `qou-v8u3`): `dH x y = 0` forces the
horizontal coordinates to agree too, hence `x = y`.  With `dH_self`, `dH_comm`,
`dH_triangle` (all on `HyperbolicMetric`) this makes `dH` a genuine metric —
NOT the conjectural `HypMinimizerUnique` route, which is the sibling z-axis
approach; this half is unconditional.

## Mathematical content (the height-controlled horizontal bound)

For an admissible `γ : x → y` of finite hyperbolic length `L := (pathLenH γ).toReal`
and any coordinate `i`:

    |y i − x i| = |∫₀¹ (γ' t) i dt| ≤ ∫₀¹ |(γ' t) i| dt ≤ ∫₀¹ ‖γ' t‖ dt.

Writing `g t := ‖γ' t‖ / z t` (the integrand of `pathLenH`, so `∫ g = L`), the
Euclidean bound `|(γ' t) i| ≤ ‖γ' t‖ = g t · z t` and the **height ceiling**
`z t ≤ x₂ · e^L` (FTC on `[0,t]` for `log z`, exactly the upper companion of
`dH_ge_logHeight`) give the pointwise domination `|(γ' t) i| ≤ (x₂ e^L) · g t`,
hence

    |y i − x i| ≤ (x₂ e^L) · ∫₀¹ g = (x₂ e^L) · L .

`dH x y = 0` means `L` can be made arbitrarily small over admissible paths;
`r ↦ x₂ e^r r → 0` as `r → 0⁺`, so `|y i − x i| = 0`.  No geodesic-uniqueness
hypothesis; the argument is the calculus-of-variations lower bound run on the
horizontal coordinate rather than the height.

Archimedean (ℝ): `exp`, `log`, `‖·‖`, ordering `0 < z` — §7c.

  -- Ref: [thurston1978] Ch. 2 §2.3 p. 12 (the metric `ds² = (dx²+dy²+dz²)/z²`)
  -- Ref: [ratcliffe] §4.6 (the upper half-space distance is a metric)
  -- Ref: [leitner2026] beans qou-v8u3 (horizontal separation), qou-322e (metric walls)

The earlier steps of this file are a chain of modules under `HyperbolicMetricSeparation/`, one
archimedean step each (issue #12834).

Archimedean step: T1 dH_eq_zero_eq
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Full separation — `dH` is a certified metric.**  `dH x y = 0 → x = y`,
combining every coordinate via `dH_eq_zero_coord` (which covers the height
coordinate too — the vertical FTC bound is the special case `i = 2`).  Together
with `dH_self`, `dH_comm`, `dH_triangle`, and `dH_nonneg` (all on `HyperbolicMetric`)
this is the full `ℝ≥0∞`-valued metric axiom set for `dH`, DERIVED — unconditional,
independent of the `HypMinimizerUnique` conjecture. -/
theorem dH_eq_zero_eq {x y : E} (hx : x ∈ upperH) (h : dH x y = 0) : x = y := by
  ext i
  exact (dH_eq_zero_coord hx h i).symm

end QOU.Archimedean.HyperbolicMetric
