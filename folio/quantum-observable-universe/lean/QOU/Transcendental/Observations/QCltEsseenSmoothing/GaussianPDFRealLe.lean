import QOU.Transcendental.Observations.QCltEsseenSmoothing.GaussianRealIicSub
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 3 of 28: `gaussianPDFReal_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gaussianPDFReal_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

theorem gaussianPDFReal_le (m : ℝ) (v : ℝ≥0) (x : ℝ) :
    gaussianPDFReal m v x ≤ (√(2 * π * v))⁻¹ := by
  rw [gaussianPDFReal]
  have : Real.exp (-(x - m) ^ 2 / (2 * v)) ≤ 1 := by
    rw [Real.exp_le_one_iff]
    exact div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg (x - m)]) (by positivity)
  calc (√(2 * π * v))⁻¹ * Real.exp (-(x - m) ^ 2 / (2 * v)) ≤ (√(2 * π * v))⁻¹ * 1 :=
        mul_le_mul_of_nonneg_left this (by positivity)
    _ = _ := mul_one _

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
