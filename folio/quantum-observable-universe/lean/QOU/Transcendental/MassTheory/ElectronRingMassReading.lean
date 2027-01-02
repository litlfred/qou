import QOU.Transcendental.MassTheory.ElectronRingMassReading.HasDerivAtMassE

/-
# The ring mass reading is a true derivative

Analytic half of `QOU.Observations.ElectronRingMassReading`: the explicit `dMassE` is the
derivative of the ring mass `[4]/q³` on `q ≠ 0`, so `uE` is `−q ∂_q log m_e`.

The earlier steps of this file are a chain of modules under `ElectronRingMassReading/`, one
archimedean step each (issue #12834).

Archimedean step: T3 uE_eq_neg_log_deriv
-/

namespace QOU.Transcendental.MassTheory.ElectronRingMassReading

open QOU.Observations.ElectronRingMassReading

/-- **`U_e = −q ∂_q log m_e`** on `q > 0`. -/
theorem uE_eq_neg_log_deriv (q : ℝ) (hq : 0 < q) :
    -(q * deriv (fun x : ℝ => qInt4 x / x ^ 3) q / (qInt4 q / q ^ 3)) = uE q := by
  have h4 : qInt4 q ≠ 0 := by unfold qInt4; simp only [Ring.inverse_eq_inv]; positivity
  have hmul := q_mul_dMassE q (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr h4)
  simp only [Ring.inverse_eq_inv, ← div_eq_mul_inv] at hmul
  rw [(hasDerivAt_massE q hq.ne').deriv, hmul, uE, Ring.inverse_eq_inv, ← div_eq_mul_inv]
  have : qInt4 q / q ^ 3 ≠ 0 := by positivity
  field_simp
  ring

end QOU.Transcendental.MassTheory.ElectronRingMassReading
