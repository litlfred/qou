import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.AbsPairLe

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `integral_gauss_cos`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The Fourier transform of a standard Gaussian. -/
theorem integral_gauss_cos {s : ℝ} (hs : 0 < s) (c : ι → ℝ) :
    ∫ v : ι → ℝ, exp (-(s / 2 * sq v)) * cos (pair c v) =
      √(2 * π / s) ^ Fintype.card ι * exp (-(sq c / (2 * s))) := by
  have hb : 0 < ((s / 2 : ℝ) : ℂ).re := by rw [Complex.ofReal_re]; positivity
  have h := congrArg Complex.re (GaussianFourier.integral_cexp_neg_mul_sum_add hb
    fun i => (c i : ℂ) * Complex.I)
  have hi := GaussianFourier.integrable_cexp_neg_mul_sum_add hb fun i => (c i : ℂ) * Complex.I
  refine Eq.trans ?_ (((integral_re hi).trans h).trans ?_)
  · refine integral_congr_ae (ae_of_all _ fun v => ?_)
    beta_reduce
    have e : -((s / 2 : ℝ) : ℂ) * ∑ i, (v i : ℂ) ^ 2 + ∑ i, (c i : ℂ) * Complex.I * v i =
        ((-(s / 2 * sq v) : ℝ) : ℂ) + (pair c v : ℝ) * Complex.I := by
      simp only [sq, pair]; push_cast
      rw [Finset.sum_mul]
      congr 1
      · ring
      · exact Finset.sum_congr rfl fun _ _ => by ring
    rw [e, RCLike.re_eq_complex_re, Complex.exp_re]
    simp
  · have e1 : ((π : ℂ) / ((s / 2 : ℝ) : ℂ)) ^ (Fintype.card ι / 2 : ℂ) =
        ((√(2 * π / s) ^ Fintype.card ι : ℝ) : ℂ) := by
      rw [show (π : ℂ) / ((s / 2 : ℝ) : ℂ) = ((2 * π / s : ℝ) : ℂ) by push_cast; field_simp,
        show (Fintype.card ι / 2 : ℂ) = ((Fintype.card ι / 2 : ℝ) : ℂ) by push_cast; rfl,
        ← Complex.ofReal_cpow (by positivity), sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul
        (by positivity)]
      congr 2; ring
    have e2 : (∑ i, ((c i : ℂ) * Complex.I) ^ 2) / (4 * ((s / 2 : ℝ) : ℂ)) =
        ((-(sq c / (2 * s)) : ℝ) : ℂ) := by
      simp only [mul_pow, Complex.I_sq, sq]
      push_cast
      rw [← Finset.sum_mul]
      field_simp; ring
    rw [e1, e2, ← Complex.ofReal_exp, ← Complex.ofReal_mul, Complex.ofReal_re]

end LatticeWalk.Decay
