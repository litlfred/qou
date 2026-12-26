import QOU.Transcendental.Observations.QCltEsseenSmoothing.FsEqFourier
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 16 of 28: `abs_fs_sub_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_fs_sub_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)

/-- **Density comparison.** `|f_v(x) − g(x)| ≤ (2π)⁻¹ ∫ |ψ(t)e^{−vt²/2} − e^{−t²/2}| dt`. -/
theorem abs_fs_sub_le {v : ℝ≥0} (hv : v ≠ 0) (x : ℝ) :
    |fs Λ w σ v x - gaussianPDFReal 0 1 x| ≤ (2 * π)⁻¹ * ∫ t : ℝ,
      ‖psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ) - (Real.exp (-t ^ 2 / 2) : ℂ)‖ := by
  have hp : (gaussianPDFReal 0 1 x : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (Real.exp (-t ^ 2 / 2) : ℂ) := by
    rw [gaussianPDFReal_eq_fourier 0 x one_ne_zero]
    congr 2; funext t
    congr 3
    · ring_nf
    · push_cast; ring
  have hv0 : (0 : ℝ) < v / 2 := by positivity
  have hA : Integrable (fun t : ℝ => cexp ((-x * t : ℝ) * I) *
      (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ))) := by
    have := integrable_mul_gauss (g := fun t : ℝ => cexp ((-x * t : ℝ) * I) * psi Λ w σ t)
      (by have := continuous_psi Λ w σ; fun_prop) (C := ∑ l ∈ Λ, |w l|) (fun t => by
        rw [norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]; exact norm_psi_le Λ w σ t) hv0
    exact this.congr (Filter.Eventually.of_forall fun t => by simp only; ring)
  have hB : Integrable (fun t : ℝ => cexp ((-x * t : ℝ) * I) * (Real.exp (-t ^ 2 / 2) : ℂ)) := by
    have := integrable_mul_gauss (g := fun t : ℝ => cexp ((-x * t : ℝ) * I))
      (by fun_prop) (C := 1) (fun t => by rw [Complex.norm_exp_ofReal_mul_I]) (b := 1 / 2)
      (by norm_num)
    exact this.congr (Filter.Eventually.of_forall fun t => by
      simp only; congr 3; ring)
  have hc : ((fs Λ w σ v x - gaussianPDFReal 0 1 x : ℝ) : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ)
        - (Real.exp (-t ^ 2 / 2) : ℂ)) := by
    rw [Complex.ofReal_sub, fs_eq_fourier Λ w σ hv, hp, ← mul_sub, ← integral_sub hA hB]
    congr 2; funext t; ring
  rw [← Real.norm_eq_abs, ← Complex.norm_real, hc, norm_mul]
  have h2pi : ‖(2 * π : ℂ)⁻¹‖ = (2 * π)⁻¹ := by
    rw [norm_inv, show (2 * π : ℂ) = ((2 * π : ℝ) : ℂ) by push_cast; rfl, Complex.norm_real,
      Real.norm_of_nonneg (by positivity)]
  rw [h2pi]
  refine mul_le_mul_of_nonneg_left ((norm_integral_le_integral_norm _).trans_eq ?_)
    (by positivity)
  congr 1; funext t
  rw [norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]

end Atomic

end QOU.Observations.QCltEsseenSmoothing
