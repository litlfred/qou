import QOU.Transcendental.Observations.QCltEsseenSmoothing.FsSub
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 18 of 28: `abs_Fs_sub_Phi_sub_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_Fs_sub_Phi_sub_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)

/-- **Distribution functions from densities.** If `|f_v − g| ≤ Δ` everywhere, then
`(F_v − Φ)` moves by at most `Δ·(b − a)` between `a ≤ b`. -/
theorem abs_Fs_sub_Phi_sub_le {v : ℝ≥0} (hv : v ≠ 0) {Δ : ℝ}
    (hΔ : ∀ x, |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ Δ) {a b : ℝ} (hab : a ≤ b) :
    |(Fs Λ w σ v b - Phi b) - (Fs Λ w σ v a - Phi a)| ≤ Δ * (b - a) := by
  have hI : IntegrableOn (fs Λ w σ v) (Ioc a b) := by
    unfold fs
    exact (integrable_finset_sum _ fun l _ =>
      (integrable_gaussianPDFReal _ _).const_mul _).integrableOn
  have e : (Fs Λ w σ v b - Phi b) - (Fs Λ w σ v a - Phi a)
      = ∫ x in Ioc a b, (fs Λ w σ v x - gaussianPDFReal 0 1 x) := by
    rw [integral_sub hI (integrable_gaussianPDFReal _ _).integrableOn, ← Fs_sub Λ w σ hv hab,
      ← gaussianReal_Iic_sub 0 one_ne_zero hab, Phi, Phi]
    ring
  rw [e, ← Real.norm_eq_abs]
  have := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Ioc a b) (C := Δ)
    (f := fun x => fs Λ w σ v x - gaussianPDFReal 0 1 x) (by simp) fun x _ => by
      rw [Real.norm_eq_abs]; exact hΔ x
  rwa [Real.volume_real_Ioc_of_le hab] at this

end Atomic

end QOU.Observations.QCltEsseenSmoothing
