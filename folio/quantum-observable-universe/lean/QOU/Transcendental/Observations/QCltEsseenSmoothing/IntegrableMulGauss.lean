import QOU.Transcendental.Observations.QCltEsseenSmoothing.IntegralSqMulExp
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 9 of 28: `integrable_mul_gauss`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integrable_mul_gauss
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

theorem integrable_mul_gauss {g : ℝ → ℂ} (hg : Continuous g) {C : ℝ} (hgC : ∀ t, ‖g t‖ ≤ C)
    {b : ℝ} (hb : 0 < b) : Integrable (fun t : ℝ => g t * (Real.exp (-b * t ^ 2) : ℂ)) := by
  refine Integrable.mono' ((integrable_exp_neg_mul_sq hb).const_mul C)
    (by fun_prop) (Filter.Eventually.of_forall fun t => ?_)
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
  exact mul_le_mul_of_nonneg_right (hgC t) (Real.exp_pos _).le

end Gaussian


/-! ## 2. The frequency integral -/


section Frequency


end Frequency

end QOU.Observations.QCltEsseenSmoothing
