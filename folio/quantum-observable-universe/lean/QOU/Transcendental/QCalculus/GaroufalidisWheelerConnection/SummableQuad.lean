import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableGaussInt

/-!
# `GaroufalidisWheelerConnection`, step 47 of 111: `summable_quad`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 summable_quad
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

/-- `Σ_i r^{2i(2i+1)}`-type summability -/
theorem summable_quad (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (a b c : ℤ) (ha : 0 < a) :
    Summable fun i : ℤ => ‖r ^ (a * i ^ 2 + b * i + c)‖ := by
  have hρ : 0 < ‖r‖ := norm_pos_iff.2 hr0
  have hS := (summable_gauss_int hρ hr (A := max (‖r‖ ^ b) (‖r‖ ^ (-b)))
    (lt_max_of_lt_left (by positivity))).mul_left (‖r‖ ^ c)
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun i => ?_) hS
  have h1 : ‖r‖ ^ (b * i) ≤ max (‖r‖ ^ b) (‖r‖ ^ (-b)) ^ i.natAbs := by
    rcases Int.eq_nat_or_neg i with ⟨m, rfl | rfl⟩
    · rw [zpow_mul, zpow_natCast, Int.natAbs_natCast]
      exact pow_le_pow_left₀ (by positivity) (le_max_left _ _) _
    · rw [show b * -(m : ℤ) = -b * m by ring, zpow_mul, zpow_natCast, Int.natAbs_neg, Int.natAbs_natCast]
      exact pow_le_pow_left₀ (by positivity) (le_max_right _ _) _
  have h2 : ‖r‖ ^ (a * i ^ 2) ≤ ‖r‖ ^ (i.natAbs ^ 2) := by
    rw [← zpow_natCast]
    refine zpow_le_zpow_right_of_le_one₀ hρ hr.le ?_
    push_cast; rw [sq_abs]; nlinarith [sq_nonneg i]
  rw [norm_zpow, zpow_add₀ hρ.ne', zpow_add₀ hρ.ne', mul_comm]
  exact mul_le_mul_of_nonneg_left (mul_le_mul h2 h1 (by positivity) (by positivity)) (by positivity)

end QOU.QCalculus.GaroufalidisWheelerConnection
