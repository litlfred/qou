import QOU.Transcendental.Observations.QCltEsseenSmoothing.GaussianPDFRealLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 4 of 28: `inv_sqrt_two_pi_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inv_sqrt_two_pi_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

theorem inv_sqrt_two_pi_le : (√(2 * π * ((1 : ℝ≥0) : ℝ)))⁻¹ ≤ 1 / 2 := by
  rw [NNReal.coe_one, mul_one, inv_eq_one_div]
  apply one_div_le_one_div_of_le (by norm_num)
  have h1 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 * π by positivity)
  have h2 := Real.sqrt_nonneg (2 * π)
  nlinarith [Real.two_le_pi]

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
