import QOU.Transcendental.Observations.QCltEsseenSmoothing.GaussianRealTail
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 7 of 28: `integrable_sq_mul_exp`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integrable_sq_mul_exp
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

theorem integrable_sq_mul_exp {s : ℝ} (hs : 0 < s) :
    Integrable (fun t : ℝ => t ^ 2 * Real.exp (-t ^ 2 / (2 * s))) := by
  have h := integrable_rpow_mul_exp_neg_mul_sq (b := 1 / (2 * s)) (by positivity)
    (s := 2) (by norm_num)
  refine h.congr (Filter.Eventually.of_forall fun t => ?_)
  simp only [Real.rpow_two]
  congr 1; congr 1; ring

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
