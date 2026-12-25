import QOU.Transcendental.Observations.QCltEsseenSmoothing.GaussIicGe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 20 of 28: `gauss_Iic_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauss_Iic_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)

theorem gauss_Iic_le (y a : ℝ) (v : ℝ≥0) {δ : ℝ} (hδ : 0 < δ) :
    (gaussianReal y v).real (Iic a) ≤ (if y ≤ a + δ then 1 else 0) + v / δ ^ 2 := by
  have hq : 0 ≤ (v : ℝ) / δ ^ 2 := by positivity
  split_ifs with h
  · linarith [measureReal_le_one (μ := gaussianReal y v) (s := Iic a)]
  · push_neg at h
    have hsub : Iic a ⊆ {x | δ ≤ |x - y|} := fun x hx => by
      simp only [mem_Iic] at hx
      simp only [mem_setOf_eq]; rw [abs_of_nonpos (by linarith)]; linarith
    linarith [(measureReal_mono hsub).trans (gaussianReal_tail y v hδ)]

variable {Λ w}


end Atomic

end QOU.Observations.QCltEsseenSmoothing
