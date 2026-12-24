import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# `poly_exp_le`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 poly_exp_le
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

/-- `(x + 1)² e^{-c x} ≤ (16/c² + 2) e^{-c x / 2}`. -/
theorem poly_exp_le {c x : ℝ} (hc : 0 < c) (hx : 0 ≤ x) :
    (x + 1) ^ 2 * exp (-(c * x)) ≤ (16 / c ^ 2 + 2) * exp (-(c / 2 * x)) := by
  have hy : 0 ≤ c / 2 * x := by positivity
  have h1 := quadratic_le_exp_of_nonneg hy
  have h2 : x ^ 2 = 4 / c ^ 2 * (c / 2 * x) ^ 2 := by field_simp; ring
  have h3 : (x + 1) ^ 2 ≤ (16 / c ^ 2 + 2) * exp (c / 2 * x) := by
    have h4 : 4 / c ^ 2 * (c / 2 * x) ^ 2 ≤ 4 / c ^ 2 * (2 * exp (c / 2 * x)) := by
      gcongr; linarith
    have h5 : 4 / c ^ 2 * (2 * exp (c / 2 * x)) = 1 / 2 * (16 / c ^ 2 * exp (c / 2 * x)) := by ring
    nlinarith [_root_.sq_nonneg (x - 1), one_le_exp hy]
  calc (x + 1) ^ 2 * exp (-(c * x)) ≤ (16 / c ^ 2 + 2) * exp (c / 2 * x) * exp (-(c * x)) := by
        gcongr
    _ = _ := by rw [mul_assoc, ← exp_add]; congr 2; ring

end LatticeGreenDecay
