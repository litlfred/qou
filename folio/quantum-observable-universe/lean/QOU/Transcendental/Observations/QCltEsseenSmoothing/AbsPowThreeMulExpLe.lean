import QOU.Transcendental.Observations.QCltEsseenSmoothing.IntegrableMulGauss
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 10 of 28: `abs_pow_three_mul_exp_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_pow_three_mul_exp_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Frequency

theorem abs_pow_three_mul_exp_le (t : ℝ) :
    |t| ^ 3 * Real.exp (-t ^ 2 / 4) ≤ 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4))) := by
  have h1 : |t| ≤ 2 * Real.exp (t ^ 2 / 8) := by
    have := Real.add_one_le_exp (t ^ 2 / 8)
    nlinarith [sq_nonneg (|t| / 2 - 1), sq_abs t, abs_nonneg t]
  have h8 : Real.exp (-t ^ 2 / (2 * 4)) * Real.exp (t ^ 2 / 8) = 1 := by
    rw [← Real.exp_add]; ring_nf; exact Real.exp_zero
  have h4 : Real.exp (-t ^ 2 / 4) = Real.exp (-t ^ 2 / (2 * 4)) * Real.exp (-t ^ 2 / (2 * 4)) := by
    rw [← Real.exp_add]; ring_nf
  have hpos := Real.exp_pos (-t ^ 2 / (2 * 4))
  have h3 : |t| ^ 3 = t ^ 2 * |t| := by rw [← sq_abs t]; ring
  rw [h4, h3]
  have : |t| * Real.exp (-t ^ 2 / (2 * 4)) ≤ 2 := by
    calc |t| * Real.exp (-t ^ 2 / (2 * 4))
        ≤ 2 * Real.exp (t ^ 2 / 8) * Real.exp (-t ^ 2 / (2 * 4)) :=
          mul_le_mul_of_nonneg_right h1 hpos.le
      _ = 2 := by rw [mul_assoc, mul_comm (Real.exp _), h8, mul_one]
  have ht2 := sq_nonneg t
  calc t ^ 2 * |t| * (Real.exp (-t ^ 2 / (2 * 4)) * Real.exp (-t ^ 2 / (2 * 4)))
      = t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)) * (|t| * Real.exp (-t ^ 2 / (2 * 4))) := by ring
    _ ≤ t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)) * 2 :=
        mul_le_mul_of_nonneg_left this (by positivity)
    _ = _ := by ring

end Frequency

end QOU.Observations.QCltEsseenSmoothing
