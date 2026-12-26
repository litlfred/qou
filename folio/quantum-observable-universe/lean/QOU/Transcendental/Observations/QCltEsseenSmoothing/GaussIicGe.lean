import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFsSubPhiSubLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 19 of 28: `gauss_Iic_ge`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauss_Iic_ge
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)

theorem gauss_Iic_ge (y a : ℝ) (v : ℝ≥0) {δ : ℝ} (hδ : 0 < δ) :
    (if y ≤ a - δ then 1 else 0) - v / δ ^ 2 ≤ (gaussianReal y v).real (Iic a) := by
  have hq : 0 ≤ (v : ℝ) / δ ^ 2 := by positivity
  split_ifs with h
  · have hsub : Ioi a ⊆ {x | δ ≤ |x - y|} := fun x hx => by
      simp only [mem_Ioi] at hx
      simp only [mem_setOf_eq]; rw [abs_of_nonneg (by linarith)]; linarith
    have ht := (measureReal_mono hsub).trans (gaussianReal_tail y v hδ)
    have hc := measureReal_compl (μ := gaussianReal y v) (measurableSet_Iic (a := a))
    rw [compl_Iic, measureReal_univ_eq_one] at hc
    linarith
  · linarith [measureReal_nonneg (μ := gaussianReal y v) (s := Iic a)]

end Atomic

end QOU.Observations.QCltEsseenSmoothing
