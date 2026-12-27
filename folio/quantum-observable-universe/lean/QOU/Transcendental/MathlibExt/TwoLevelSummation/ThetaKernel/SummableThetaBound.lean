import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.InvThetaShift

/-!
# The theta kernel on a spiral: `summable_theta_bound`

A step of `ThetaKernel`.

Archimedean step: T2 summable_theta_bound
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

theorem summable_theta_bound {ℓ : ℂ} (hℓ : 0 < ℓ.re) (R : ℝ) (hR : 1 ≤ R) :
    Summable fun k : ℤ => ‖(Complex.exp ℓ)⁻¹‖ ^ tri k * (R ^ k + R⁻¹ ^ k) := by
  have hq0 : (Complex.exp ℓ)⁻¹ ≠ 0 := inv_ne_zero (Complex.exp_ne_zero _)
  have hq : ‖(Complex.exp ℓ)⁻¹‖ < 1 := by
    rw [← Complex.exp_neg, Complex.norm_exp, Real.exp_lt_one_iff]; simpa
  have h0 : (0 : ℝ) < R := by linarith
  have h1 := (jacobiThetaTerm_summable (t := (R : ℂ)) (Complex.ofReal_ne_zero.2 h0.ne') hq0 hq).norm
  have h2 := (jacobiThetaTerm_summable (t := ((R⁻¹ : ℝ) : ℂ))
    (Complex.ofReal_ne_zero.2 (inv_ne_zero h0.ne')) hq0 hq).norm
  refine (h1.add h2).congr fun k => ?_
  rw [norm_jacobiThetaTerm, norm_jacobiThetaTerm, Complex.norm_real, Complex.norm_real,
    Real.norm_of_nonneg h0.le, Real.norm_of_nonneg (inv_nonneg.2 h0.le)]
  ring

end MathlibExt.TwoLevel
