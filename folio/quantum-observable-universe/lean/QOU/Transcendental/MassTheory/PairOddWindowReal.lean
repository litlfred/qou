import QOU.MassTheory.PairOddWindow
import QOU.Transcendental.MassTheory.PairOddBoundReal

/-!
# QOU.Transcendental.MassTheory.PairOddWindowReal — `Real.sqrt` Window Wrapper

Instantiates `pair42_all_odd_fail_algebraic_window` from `QOU/MassTheory/PairOddWindow.lean`
with `s19 = Real.sqrt 19`.
-/

namespace QOU.Mass.PairOddWindow

open QOU.Mass.PairCharsTL6 QOU.Mass.BondCubicTL6 QOU.KernelOperator

/-- For real `q > 1` with `(√19 − 3)/2 ≤ (q − q⁻¹)² ≤ √3 − 1`, `tr(P · B^{k+1}) < 0` for every
even `k`. -/
theorem pair42_all_odd_fail_window (q : ℝ) (hq : 1 < q)
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (_hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    LinearMap.trace ℝ _ (pairPrefix q q⁻¹ * kop (bondS6D2 q q⁻¹) ^ (k + 1)) < 0 := by
  have hq0 : q ≠ 0 := by positivity
  have h := pair42_all_odd_fail_algebraic_window (isUnit_iff_ne_zero.mpr two_ne_zero)
    (Units.mk0 q hq0) (Real.sqrt 19) (Real.sqrt_nonneg 19) (Real.sq_sqrt (by norm_num))
    (by simp only [Units.val_inv_eq_inv_val, Units.val_mk0, Ring.inverse_eq_inv',
          ← div_eq_mul_inv]; exact hlo) he
  simpa only [Units.val_inv_eq_inv_val, Units.val_mk0] using h

end QOU.Mass.PairOddWindow
