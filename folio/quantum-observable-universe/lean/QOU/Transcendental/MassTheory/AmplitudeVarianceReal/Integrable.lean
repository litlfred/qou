import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# `AmplitudeVarianceReal`: `integrable_moment`

One step of the chain whose overview is in `AmplitudeVarianceReal.lean`.

Archimedean step: T3 integrable_moment
-/

set_option autoImplicit false

namespace QOU.Archimedean.AmplitudeVarianceReal

open MeasureTheory Real

/-- The action of one real mode, `S(a) = ½ T a² + ¼ u a⁴ + ⅙ v a⁶`. -/
noncomputable def action (T u v a : ℝ) : ℝ := T / 2 * a ^ 2 + u / 4 * a ^ 4 + v / 6 * a ^ 6

/-- Every power of the amplitude is integrable against `e^{−S}`. -/
theorem integrable_moment {T u v : ℝ} (hT : 0 < T) (hu : 0 ≤ u) (hv : 0 ≤ v) (n : ℕ) :
    Integrable fun a : ℝ => a ^ n * exp (-action T u v a) := by
  have h := integrable_rpow_mul_exp_neg_mul_sq (half_pos hT) (s := n)
    (by have := Nat.cast_nonneg (α := ℝ) n; linarith)
  refine h.mono (by unfold action; fun_prop) (Filter.Eventually.of_forall fun a => ?_)
  rw [rpow_natCast, norm_mul, norm_mul, norm_of_nonneg (exp_pos _).le, norm_of_nonneg (exp_pos _).le]
  refine mul_le_mul_of_nonneg_left (exp_le_exp.2 ?_) (norm_nonneg _)
  have h4 : 0 ≤ u / 4 * a ^ 4 := by positivity
  have h6 : 0 ≤ v / 6 * a ^ 6 := by positivity
  unfold action
  linarith

end QOU.Archimedean.AmplitudeVarianceReal
