import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.ThetaExp

/-!
# The theta kernel on a spiral: `differentiable_theta_exp`

A step of `ThetaKernel`.

Archimedean step: T2 differentiable_theta_exp
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

theorem differentiable_theta_exp {ℓ : ℂ} (hℓ : 0 < ℓ.re) :
    Differentiable ℂ fun u => theta (Complex.exp ℓ)⁻¹ (Complex.exp u) := by
  have hτ : 0 < (Complex.I * ℓ / (2 * Real.pi)).im := by
    rw [show (2 * Real.pi : ℂ) = ((2 * Real.pi : ℝ) : ℂ) by push_cast; ring, Complex.div_ofReal_im]
    simp only [Complex.mul_im, Complex.I_re, Complex.I_im, zero_mul, one_mul, zero_add]
    positivity
  intro u
  simp only [theta_exp]
  exact (differentiableAt_jacobiTheta₂_fst _ hτ).comp u (by fun_prop)

end MathlibExt.TwoLevel
