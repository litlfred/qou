import QOU.Transcendental.Observations.QCltEsseenSmoothing.GaussIicLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 21 of 28: `Fs_ge`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Fs_ge
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)
variable {Λ w}

theorem Fs_ge (hw : ∀ l ∈ Λ, 0 ≤ w l) (h1 : ∑ l ∈ Λ, w l = 1) (v : ℝ≥0) (a : ℝ) {δ : ℝ}
    (hδ : 0 < δ) : Fd Λ w σ (a - δ) - v / δ ^ 2 ≤ Fs Λ w σ v a := by
  have : Fd Λ w σ (a - δ) - v / δ ^ 2
      = ∑ l ∈ Λ, w l * ((if l / σ ≤ a - δ then 1 else 0) - v / δ ^ 2) := by
    rw [Fd]; simp_rw [mul_sub]; rw [Finset.sum_sub_distrib, ← Finset.sum_mul, h1, one_mul]
  rw [this, Fs]
  exact Finset.sum_le_sum fun l hl =>
    mul_le_mul_of_nonneg_left (gauss_Iic_ge _ _ _ hδ) (hw l hl)

end Atomic

end QOU.Observations.QCltEsseenSmoothing
