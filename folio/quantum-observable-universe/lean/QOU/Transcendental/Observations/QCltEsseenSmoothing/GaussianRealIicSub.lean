import QOU.Transcendental.Observations.QCltEsseenSmoothing
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 2 of 28: `gaussianReal_Iic_sub`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gaussianReal_Iic_sub
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

/-- The Gaussian distribution function as an integral of its density. -/
theorem gaussianReal_Iic_sub (m : ℝ) {v : ℝ≥0} (hv : v ≠ 0) {a b : ℝ} (hab : a ≤ b) :
    (gaussianReal m v).real (Iic b) - (gaussianReal m v).real (Iic a)
      = ∫ x in Ioc a b, gaussianPDFReal m v x := by
  rw [← measureReal_diff (Iic_subset_Iic.2 hab) measurableSet_Iic, Iic_sdiff_Iic,
    measureReal_def, gaussianReal_apply_eq_integral _ hv,
    ENNReal.toReal_ofReal (setIntegral_nonneg measurableSet_Ioc
      fun x _ => gaussianPDFReal_nonneg m v x)]

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
