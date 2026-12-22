import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 79 of 109: `norm_zpow_le`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 norm_zpow_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- An integer power is bounded by the same power of a common bound of `y` and `y⁻¹`. -/
theorem norm_zpow_le {y : ℂ} {R : ℝ} (h1 : ‖y‖ ≤ R) (h2 : ‖y⁻¹‖ ≤ R) (n : ℤ) :
    ‖y ^ n‖ ≤ R ^ n.natAbs := by
  rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
  · rw [zpow_natCast, norm_pow, Int.natAbs_natCast]; exact pow_le_pow_left₀ (norm_nonneg _) h1 _
  · rw [zpow_neg, ← inv_zpow, zpow_natCast, norm_pow, Int.natAbs_neg, Int.natAbs_natCast]
    exact pow_le_pow_left₀ (norm_nonneg _) h2 _

end QOU.QCalculus.GaroufalidisWheelerConnection
