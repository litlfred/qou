import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel
import QOU.Transcendental.MathlibExt.QBorel.ThetaShift
import QOU.Transcendental.MathlibExt.QBorel.InverseProduct
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# The theta kernel on a spiral: `theta_ne_zero`

A step of `ThetaKernel`.

Archimedean step: T2 theta_ne_zero
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

/-- The theta function vanishes only on `-q^ℤ`. -/
theorem theta_ne_zero {q y : ℂ} (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (hy : y ≠ 0) (h : ∀ n : ℤ,
    y ≠ -q ^ n) :
    theta q y ≠ 0 := by
  have hz : -y ≠ 0 := neg_ne_zero.2 hy
  have hz' : ∀ n : ℤ, -y ≠ q ^ n := fun n hn => h n (by rw [← hn, neg_neg])
  have h2 := JacobiTripleProductAnalytic.jacobiTripleProduct (-y / q) q (div_ne_zero hz hq0) hq0 hq
  rw [mul_div_cancel₀ _ hq0, inv_div] at h2
  rw [theta, h2]
  refine mul_ne_zero (mul_ne_zero ?_ ?_) (pochInf_ne_zero hq hq)
  · refine pochInf_ne_zero_of_forall hq fun n hn => hz' (-n) ?_
    rw [zpow_neg, zpow_natCast]; exact eq_inv_of_mul_eq_one_left hn
  · refine pochInf_ne_zero_of_forall hq fun n hn => hz' (n + 1) ?_
    rw [div_mul_eq_mul_div, div_eq_one_iff_eq hz] at hn
    rw [← hn, zpow_add_one₀ hq0, zpow_natCast, mul_comm]

end MathlibExt.TwoLevel
