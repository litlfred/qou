import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt.IntegralTiltEval

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `integral_exp_tiltEval`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- **The tilt does not change the Fourier coefficients of `exp p`.** -/
theorem integral_exp_tiltEval [DecidableEq ι] (l : ι → ℝ) (x : ι → ℤ)
    (p : AddMonoidAlgebra ℂ (ι → ℤ)) :
    HasSum (fun n : ℕ => (2 * π : ℂ) ^ Fintype.card ι * ((n.factorial : ℂ)⁻¹ • p ^ n).coeff x)
      (∫ θ in zone ι, Complex.exp (tiltEval l θ p) *
        Complex.exp (-((dot x l : ℝ) + (dot x θ : ℝ) * Complex.I))) := by
  obtain ⟨C, hC⟩ := isCompact_zone.exists_bound_of_continuousOn
    (continuous_tiltEval (ι := ι) l p).continuousOn
  obtain ⟨D, hD⟩ := isCompact_zone.exists_bound_of_continuousOn
    (f := fun θ : ι → ℝ => Complex.exp (-((dot x l : ℝ) + (dot x θ : ℝ) * Complex.I)))
    (by fun_prop)
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC 0 zero_mem_zone)
  simp only [← integral_tiltEval l]
  refine hasSum_integral_of_dominated_convergence (fun n _ => C ^ n / n.factorial * D)
    (fun n => ?_) (fun n => ?_) ?_ ?_ ?_
  · exact (((continuous_tiltEval l _).mul (by fun_prop)).continuousOn.aestronglyMeasurable
      measurableSet_zone)
  · refine (ae_restrict_iff' measurableSet_zone).2 (ae_of_all _ fun θ hθ => ?_)
    rw [norm_mul, map_smul, map_pow, norm_smul, norm_pow, norm_inv, Complex.norm_natCast]
    change _ ≤ C ^ n / n.factorial * D
    rw [div_eq_inv_mul]
    exact mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (hC θ hθ) n)
      (by positivity)) (hD θ hθ) (norm_nonneg _) (by positivity)
  · exact ae_of_all _ fun _ => (Real.summable_pow_div_factorial C).mul_right D
  · exact integrableOn_const (isCompact_zone.measure_lt_top.ne)
  · refine ae_of_all _ fun θ => ?_
    refine HasSum.mul_right _ ?_
    simp only [map_smul, map_pow]
    simpa only [smul_eq_mul, div_eq_inv_mul, Complex.exp_eq_exp_ℂ] using
      NormedSpace.expSeries_div_hasSum_exp (tiltEval l θ p)

end LatticeWalk.Decay
