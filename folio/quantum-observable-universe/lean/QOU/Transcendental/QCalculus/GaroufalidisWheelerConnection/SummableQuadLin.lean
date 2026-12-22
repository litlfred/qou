import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableQuad

/-!
# `GaroufalidisWheelerConnection`, step 67 of 109: `summable_quad_lin`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 summable_quad_lin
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

/-- A quadratic exponential with a linear weight is summable. -/
theorem summable_quad_lin (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (a b c : ℤ) (ha : 0 < a) :
    Summable fun k : ℕ => ((k : ℝ) + 1) * ‖r ^ (a * (k : ℤ) ^ 2 + b * k + c)‖ := by
  have hρ : 0 < ‖r‖ := norm_pos_iff.2 hr0
  obtain ⟨M, hM⟩ : ∃ M : ℕ, ‖r‖ ^ M < 1 / 2 := exists_pow_lt_of_lt_one (by norm_num) hr
  have h := (summable_quad hr0 hr a (b - M) c ha).comp_injective (Nat.cast_injective (R := ℤ))
  refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun k => ?_) h
  simp only [Function.comp_apply]
  rw [show a * (k : ℤ) ^ 2 + b * k + c = (a * (k : ℤ) ^ 2 + (b - M) * k + c) + M * k by ring,
    zpow_add₀ hr0, norm_mul, zpow_mul, zpow_natCast, zpow_natCast, norm_pow, norm_pow]
  have h2 : ((k : ℝ) + 1) ≤ 2 ^ k := by exact_mod_cast Nat.lt_two_pow_self (n := k)
  have h3 : ((k : ℝ) + 1) * (‖r‖ ^ M) ^ k ≤ 1 := by
    calc ((k : ℝ) + 1) * (‖r‖ ^ M) ^ k ≤ 2 ^ k * (1 / 2) ^ k := by gcongr
      _ = 1 := by rw [← mul_pow]; norm_num
  calc _ = ‖r ^ (a * (k : ℤ) ^ 2 + (b - M) * k + c)‖ * (((k : ℝ) + 1) * (‖r‖ ^ M) ^ k) := by ring
    _ ≤ _ := mul_le_of_le_one_right (norm_nonneg _) h3

end QOU.QCalculus.GaroufalidisWheelerConnection
