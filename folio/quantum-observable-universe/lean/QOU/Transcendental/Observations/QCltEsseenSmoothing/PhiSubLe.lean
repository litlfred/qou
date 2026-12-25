import QOU.Transcendental.Observations.QCltEsseenSmoothing.InvSqrtTwoPiLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 5 of 28: `Phi_sub_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Phi_sub_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Gaussian

/-- **The standard normal distribution function is `1/2`-Lipschitz.** -/
theorem Phi_sub_le {a b : ℝ} (hab : a ≤ b) :
    (gaussianReal 0 1).real (Iic b) - (gaussianReal 0 1).real (Iic a) ≤ (b - a) / 2 := by
  rw [gaussianReal_Iic_sub 0 one_ne_zero hab]
  have h := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc a b)
    (f := gaussianPDFReal 0 1) (C := 1 / 2) (by simp) fun x _ => by
      rw [Real.norm_of_nonneg (gaussianPDFReal_nonneg _ _ _)]
      exact (gaussianPDFReal_le 0 1 x).trans inv_sqrt_two_pi_le
  rw [Real.volume_real_Ioc_of_le hab] at h
  linarith [le_abs_self (∫ x in Ioc a b, gaussianPDFReal 0 1 x), Real.norm_eq_abs
    (∫ x in Ioc a b, gaussianPDFReal 0 1 x)]

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
