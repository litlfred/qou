import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.ThetaNeZero

/-!
# The theta kernel on a spiral: `theta_exp`

A step of `ThetaKernel`.

Archimedean step: T2 theta_exp
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

/-- `θ` in the variable `log`, as the theta function of two variables. -/
theorem theta_exp (ℓ u : ℂ) : theta (Complex.exp ℓ)⁻¹ (Complex.exp u) =
    jacobiTheta₂ ((u + ℓ / 2) / (2 * Real.pi * Complex.I)) (Complex.I * ℓ / (2 * Real.pi)) := by
  have hpi : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  rw [theta, jacobiTheta, jacobiTheta₂]
  refine tsum_congr fun n => ?_
  have h2 : (tri n : ℂ) = n * (n + 1) / 2 := by
    rw [eq_div_iff two_ne_zero, mul_comm]; exact_mod_cast two_mul_tri n
  rw [jacobiThetaTerm, jacobiTheta₂_term, div_inv_eq_mul, ← Complex.exp_neg,
    ← Complex.exp_int_mul, mul_comm ((-1 : ℂ) ^ n), mul_assoc, ← mul_zpow,
    show -1 * (-Complex.exp u * Complex.exp ℓ) = Complex.exp (u + ℓ) by rw [Complex.exp_add]; ring,
    ← Complex.exp_int_mul, ← Complex.exp_add, h2]
  congr 1
  field_simp
  linear_combination (n ^ 2 * ℓ : ℂ) * (-Complex.I_sq)

end MathlibExt.TwoLevel
