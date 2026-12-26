import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# The Gaussian moments

Bean qou-vlow. The constants `∫ x^j exp (-x²) dx` of the saddle point expansion.

Archimedean step: T3 integrable_pow_mul_exp
-/

set_option autoImplicit false

namespace GaussianSaddle

open Filter Topology MeasureTheory Set Complex

/-- The Gaussian moment `∫ x^j exp (-x²) dx`. -/
noncomputable def moment (j : ℕ) : ℝ := ∫ x : ℝ, x ^ j * Real.exp (-x ^ 2)

/-- `x^j exp (-x²)` is integrable. -/
theorem integrable_pow_mul_exp (j : ℕ) : Integrable fun x : ℝ => x ^ j * Real.exp (-x ^ 2) := by
  have := integrable_rpow_mul_exp_neg_mul_sq (b := 1) one_pos (s := j)
    (by have := (Nat.cast_nonneg j : (0 : ℝ) ≤ j); linarith)
  simpa using this

end GaussianSaddle
