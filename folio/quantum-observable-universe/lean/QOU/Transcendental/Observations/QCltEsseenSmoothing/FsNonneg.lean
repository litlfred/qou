import QOU.Transcendental.Observations.QCltEsseenSmoothing.OneSubPhiLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 26 of 28: `Fs_nonneg`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Fs_nonneg
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)
variable {Λ w}

theorem Fs_nonneg (hw : ∀ l ∈ Λ, 0 ≤ w l) (v : ℝ≥0) (a : ℝ) : 0 ≤ Fs Λ w σ v a :=
  Finset.sum_nonneg fun l hl => mul_nonneg (hw l hl) measureReal_nonneg

end Atomic

end QOU.Observations.QCltEsseenSmoothing
