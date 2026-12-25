import QOU.Transcendental.Observations.QCltEsseenSmoothing.ContinuousPsi
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 15 of 28: `fs_eq_fourier`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fs_eq_fourier
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Atomic
variable (Λ : Finset ℝ) (w : ℝ → ℝ) (σ : ℝ)
export QOU.Core.QCltEsseenSmoothingAlgebra (Fd Fd_mono Fd_nonneg Fd_le_one Fd_neg_le one_sub_Fd_le)

/-- **Fourier representation of the smoothed density.**
`f_v(x) = (2π)⁻¹ ∫ e^{−ixt} ψ(t) e^{−v t²/2} dt`. -/
theorem fs_eq_fourier {v : ℝ≥0} (hv : v ≠ 0) (x : ℝ) :
    (fs Λ w σ v x : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ)) := by
  have hv0 : (0 : ℝ) < v / 2 := by positivity
  have hterm : ∀ l, (gaussianPDFReal (l / σ) v x : ℂ) = (2 * π : ℂ)⁻¹ * ∫ t : ℝ,
      cexp ((-x * t : ℝ) * I) * (cexp (((l / σ) * t : ℝ) * I) *
        (Real.exp (-(v / 2) * t ^ 2) : ℂ)) := fun l => by
    rw [gaussianPDFReal_eq_fourier _ _ hv]
    congr 2; funext t
    rw [← mul_assoc, ← Complex.exp_add]
    congr 2; push_cast; ring
  have hint : ∀ l ∈ Λ, Integrable (fun t : ℝ => (w l : ℂ) * (cexp ((-x * t : ℝ) * I) *
      (cexp (((l / σ) * t : ℝ) * I) * (Real.exp (-(v / 2) * t ^ 2) : ℂ)))) := fun l _ => by
    have := integrable_mul_gauss (g := fun t : ℝ => (w l : ℂ) * (cexp ((-x * t : ℝ) * I) *
      cexp (((l / σ) * t : ℝ) * I))) (by fun_prop) (C := |w l|) (fun t => by
        rw [norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_exp_ofReal_mul_I,
          Complex.norm_real, Real.norm_eq_abs]; simp) hv0
    refine this.congr (Filter.Eventually.of_forall fun t => ?_)
    ring
  rw [fs, Complex.ofReal_sum]
  have hfun : (fun t : ℝ => cexp ((-x * t : ℝ) * I) *
      (psi Λ w σ t * (Real.exp (-(v / 2) * t ^ 2) : ℂ))) = fun t => ∑ l ∈ Λ,
        (w l : ℂ) * (cexp ((-x * t : ℝ) * I) * (cexp (((l / σ) * t : ℝ) * I) *
          (Real.exp (-(v / 2) * t ^ 2) : ℂ))) := by
    funext t; rw [psi, Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun l _ => by ring
  rw [hfun, integral_finset_sum _ hint, Finset.mul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Complex.ofReal_mul, hterm, integral_const_mul]; ring

end Atomic

end QOU.Observations.QCltEsseenSmoothing
