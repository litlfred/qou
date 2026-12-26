import QOU.Transcendental.Observations.MomentDeterminacy.IntegrableExp

/-!
# MomentDeterminacy: `integrable_pow`

One archimedean statement of `QOU.Transcendental.Observations.MomentDeterminacy`.

Archimedean step: T3 integrable_pow
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.MomentDeterminacy

open MeasureTheory ProbabilityTheory Set Filter Topology Complex

variable {m : Measure ℝ} {g : ℝ → ℝ} {δ : ℝ}

theorem integrable_pow (hδ : 0 < δ) (hm : AEStronglyMeasurable g m)
    (hg : Integrable (fun x => Real.exp (δ * |x|) * g x) m) (n : ℕ) :
    Integrable (fun x => x ^ n * g x) m := by
  refine (hg.const_mul (n.factorial / δ ^ n)).mono
    ((by fun_prop : Measurable fun x : ℝ => x ^ n).aestronglyMeasurable.mul hm)
    (Eventually.of_forall fun x => ?_)
  rw [← mul_assoc, norm_mul, norm_mul]
  refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
  have h := Real.pow_div_factorial_le_exp (δ * |x|) (by positivity) n
  have h2 : (0 : ℝ) ≤ n.factorial / δ ^ n * Real.exp (δ * |x|) := by positivity
  rw [Real.norm_of_nonneg h2, norm_pow, Real.norm_eq_abs]
  rw [mul_pow, div_le_iff₀ (by positivity)] at h
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
  linarith

end QOU.Transcendental.Observations.MomentDeterminacy
