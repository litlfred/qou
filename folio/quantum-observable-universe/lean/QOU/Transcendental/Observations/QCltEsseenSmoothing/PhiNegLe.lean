import QOU.Transcendental.Observations.QCltEsseenSmoothing.PhiMono
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 24 of 28: `Phi_neg_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Phi_neg_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)
variable {Λ w}

theorem Phi_neg_le {c : ℝ} (hc : 0 < c) : Phi (-c) ≤ 1 / c ^ 2 := by
  have hsub : Iic (-c) ⊆ {x : ℝ | c ≤ |x - 0|} := fun x hx => by
    simp only [mem_Iic] at hx
    simp only [mem_setOf_eq, sub_zero]; rw [abs_of_nonpos (by linarith)]; linarith
  have := (measureReal_mono hsub).trans (gaussianReal_tail 0 1 hc)
  simpa [Phi] using this

end Atomic

end QOU.Observations.QCltEsseenSmoothing
