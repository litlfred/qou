import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableGaussInt

/-!
# `GaroufalidisWheelerConnection`, step 76 of 109: `summable_theta`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 summable_theta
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

variable {r : ℂ}

/-- A theta series with a linear weight converges absolutely. -/
theorem summable_theta (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (a b : ℤ) (ha : 0 < a) {s : ℂ} (hs : s ≠ 0) :
    Summable fun i : ℤ => ((i.natAbs : ℝ) + 1) * ‖r ^ (a * i ^ 2 + b * i) * s ^ i‖ := by
  have hρ : 0 < ‖r‖ := norm_pos_iff.2 hr0
  have hσ : 0 < ‖s‖ := norm_pos_iff.2 hs
  set M := max (‖r‖ ^ b * ‖s‖) (‖r‖ ^ b * ‖s‖)⁻¹
  have hM : 0 < M := lt_max_of_lt_left (by positivity)
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun i => ?_)
    (summable_gauss_int hρ hr (A := 2 * M) (by positivity))
  have h1 : (‖r‖ ^ b * ‖s‖) ^ i ≤ M ^ i.natAbs := by
    rcases Int.eq_nat_or_neg i with ⟨m, rfl | rfl⟩
    · rw [zpow_natCast, Int.natAbs_natCast]
      exact pow_le_pow_left₀ (by positivity) (le_max_left _ _) _
    · rw [zpow_neg, ← inv_zpow, zpow_natCast, Int.natAbs_neg, Int.natAbs_natCast]
      exact pow_le_pow_left₀ (by positivity) (le_max_right _ _) _
  have h2 : ‖r‖ ^ (a * i ^ 2) ≤ ‖r‖ ^ (i.natAbs ^ 2) := by
    rw [← zpow_natCast]
    refine zpow_le_zpow_right_of_le_one₀ hρ hr.le ?_
    push_cast; rw [sq_abs]; nlinarith [sq_nonneg i]
  have h3 : ((i.natAbs : ℝ) + 1) ≤ 2 ^ i.natAbs := by
    exact_mod_cast Nat.lt_two_pow_self (n := i.natAbs)
  have e : ‖r ^ (a * i ^ 2 + b * i) * s ^ i‖ = ‖r‖ ^ (a * i ^ 2) * (‖r‖ ^ b * ‖s‖) ^ i := by
    rw [norm_mul, norm_zpow, norm_zpow, zpow_add₀ hρ.ne', zpow_mul _ b, mul_zpow]; ring
  rw [e]
  calc _ ≤ 2 ^ i.natAbs * (‖r‖ ^ (i.natAbs ^ 2) * M ^ i.natAbs) :=
        mul_le_mul h3 (mul_le_mul h2 h1 (by positivity) (by positivity)) (by positivity) (by positivity)
    _ = _ := by rw [mul_pow]; ring

end QOU.QCalculus.GaroufalidisWheelerConnection
