import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.DifferentiableThetaExp

/-!
# The theta kernel on a spiral: `inv_theta_shift`

A step of `ThetaKernel`.

Archimedean step: T2 inv_theta_shift
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

/-- `1/θ(e^(u + kℓ)) = p^(-k(k+1)/2) e^(-ku) / θ(e^u)`. -/
theorem inv_theta_shift {ℓ : ℂ} (hℓ : 0 < ℓ.re) (u : ℂ) (k : ℤ) :
    (theta (Complex.exp ℓ)⁻¹ (Complex.exp (u + k * ℓ)))⁻¹ =
      (Complex.exp ℓ)⁻¹ ^ tri k * Complex.exp (-u) ^ k *
          (theta (Complex.exp ℓ)⁻¹ (Complex.exp u))⁻¹ := by
  have hq0 : (Complex.exp ℓ)⁻¹ ≠ 0 := inv_ne_zero (Complex.exp_ne_zero _)
  have hq : ‖(Complex.exp ℓ)⁻¹‖ < 1 := by
    rw [← Complex.exp_neg, Complex.norm_exp, Real.exp_lt_one_iff]; simpa
  have h := theta_zpow_mul hq0 hq (Complex.exp_ne_zero u) (-k)
  have e : tri (-k - 1) = tri k := by
    have h1 := two_mul_tri (-k - 1); have h2 := two_mul_tri k
    have : 2 * tri (-k - 1) = 2 * tri k := by rw [h1, h2]; ring
    omega
  rw [e, inv_zpow, zpow_neg, inv_inv, ← Complex.exp_int_mul, ← Complex.exp_add, add_comm] at h
  rw [h, inv_div, Complex.exp_neg, inv_zpow (Complex.exp u), zpow_neg]
  ring

end MathlibExt.TwoLevel
