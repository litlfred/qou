import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.MeasurePreservingIntAdd

/-!
# The theta kernel on a spiral: `zpow_le_add`

A step of `ThetaKernel`.

Archimedean step: T2 zpow_le_add
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

/-- `x^k ≤ R^k + R^(-k)` if `|log x| ≤ log R`. -/
theorem zpow_le_add {x R : ℝ} (hx : 0 < x) (hR : 0 < R) (h : |Real.log x| ≤ Real.log R) (k : ℤ) :
    x ^ k ≤ R ^ k + R⁻¹ ^ k := by
  have h2 : x ≤ R := (Real.log_le_log_iff hx hR).1 ((le_abs_self _).trans h)
  have h1 : R⁻¹ ≤ x := (Real.log_le_log_iff (by positivity) hx).1 (by
    rw [Real.log_inv]; exact (abs_le.1 h).1)
  rcases k with n | n
  · simp only [Int.ofNat_eq_coe, zpow_natCast]
    exact (pow_le_pow_left₀ hx.le h2 n).trans (le_add_of_nonneg_right (by positivity))
  · simp only [zpow_negSucc]
    refine le_trans ?_ (le_add_of_nonneg_left (by positivity))
    exact inv_anti₀ (by positivity) (pow_le_pow_left₀ (by positivity) h1 _)

end MathlibExt.TwoLevel
