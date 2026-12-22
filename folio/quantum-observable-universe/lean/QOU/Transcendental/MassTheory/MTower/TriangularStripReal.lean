import QOU.MassTheory.MTower.TriangularStrip
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Core.TriangularStripRealAlgebra

/-!
# The triangular strip — evaluation layer (`ℝ`)

Archimedean half (§7c) of `TriangularStrip.lean`, bean `qou-mx0b`.

* `tri_angles_close`: for `x, y > 0` with `xy < 1`, the three half-angles
  `θ₂ = arctan x`, `θ₃ = arctan y` and `θ₁ = arctan((1 − xy)/(x + y))` sum to `π/2`, so the
  triangle faces close and the weights `(a, b, d) = ((1 − xy)/(x + y), x, y)` are Kenyon's
  critical weights. On the matching curve `xy < 1` holds automatically (`tri_curve_xy_lt_one`).
* `tri_curve_exists_unique`: for `m² > 0` and every `y ≥ 0` with `2y² < m²` there is exactly one
  `x > 0` on the curve `2(x + y)² = m²(1 − xy)`. The triangular class is therefore a one-parameter
  family of critical strips whose Dirichlet reduction is `T` (with `tri_dirichlet_eq_ladder`).
  At `y = 0` it is the square strip (`tri_curve_square`); its mirror point `x = y` is unique
  (`tri_curve_mirror`).

No `sorry`, no axiom.

Archimedean step: T3 `tri_angles_close`. The remaining 1 statement(s) of this file are one per module in the `TriangularStripReal/` chain; import `QOU.Transcendental.MassTheory.MTower.TriangularStripReal.TriFamily` for all of them.

-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open Real

/-- The triangle faces close: `θ₁ + θ₂ + θ₃ = π/2`. -/
theorem tri_angles_close {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (hxy : x * y < 1) :
    Real.arctan ((1 - x * y) / (x + y)) + Real.arctan x + Real.arctan y = π / 2 := by
  have h1 := Real.arctan_add hxy
  have hpos : 0 < (x + y) / (1 - x * y) := div_pos (by linarith) (by linarith)
  have h2 := Real.arctan_inv_of_pos hpos
  rw [inv_div] at h2
  linarith

/-- **P2.** For every `y ≥ 0` with `2y² < m²` the curve `2(x + y)² = m²(1 − xy)` has exactly
one point with `x > 0`: `tri_curve_exists_unique_of_sq` at the real square root of the
discriminant, which is nonnegative because `2y² < m²`. -/
theorem tri_curve_exists_unique {m2 y : ℝ} (hm : 0 < m2) (hy : 0 ≤ y) (hym : 2 * y ^ 2 < m2) :
    ∃! x : ℝ, 0 < x ∧ 2 * (x + y) ^ 2 = m2 * (1 - x * y) := by
  have hd : 0 ≤ ((4 + m2) * y) ^ 2 - 8 * (2 * y ^ 2 - m2) := by
    nlinarith [sq_nonneg ((4 + m2) * y)]
  have e : 4 * ((√(((4 + m2) * y) ^ 2 - 8 * (2 * y ^ 2 - m2)) - (4 + m2) * y) / 4) + (4 + m2) * y
      = √(((4 + m2) * y) ^ 2 - 8 * (2 * y ^ 2 - m2)) := by ring
  exact tri_curve_exists_unique_of_sq hm hy hym (e ▸ Real.sqrt_nonneg _) (by rw [e, Real.sq_sqrt hd])

end QOU.MassTheory.MTower.KenyonChainKron
