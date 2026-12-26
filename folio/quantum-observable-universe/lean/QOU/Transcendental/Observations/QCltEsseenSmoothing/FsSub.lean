import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFsSubLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 17 of 28: `Fs_sub`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Fs_sub
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)

/-- The smoothed distribution function is the integral of the smoothed density. -/
theorem Fs_sub {v : ℝ≥0} (hv : v ≠ 0) {a b : ℝ} (hab : a ≤ b) :
    Fs Λ w σ v b - Fs Λ w σ v a = ∫ x in Ioc a b, fs Λ w σ v x := by
  rw [Fs, Fs, ← Finset.sum_sub_distrib]
  unfold fs
  rw [integral_finset_sum _ fun l _ =>
    ((integrable_gaussianPDFReal _ _).const_mul _).integrableOn]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [← mul_sub, gaussianReal_Iic_sub _ hv hab, integral_const_mul]

end Atomic

end QOU.Observations.QCltEsseenSmoothing
