import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.HarmBound

/-!
# `GaroufalidisWheelerConnection`, step 66 of 111: `logWeight_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 logWeight_bound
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

/-- `logWeight` grows at most linearly in `m` and in `k`. -/
theorem logWeight_bound (hr : ‖r‖ < 1) : ∃ C : ℝ, 0 ≤ C ∧ ∀ (m : ℤ) (k : ℕ), ‖logWeight r m k‖ ≤ C * ((|m| : ℤ) + 1) * (k + 1) := by
  obtain ⟨C, h0, hC⟩ := harm_bound (norm_pow_four_lt hr)
  refine ⟨C + 1 + ‖2 * lambertSum (r ^ 4)‖, by positivity, fun m k => ?_⟩
  unfold logWeight
  have h1 : ‖(m : ℂ)‖ = (|m| : ℤ) := by rw [Complex.norm_intCast]; push_cast; rfl
  have hm : (0 : ℝ) ≤ (|m| : ℤ) := by exact_mod_cast abs_nonneg m
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hL := norm_nonneg (2 * lambertSum (r ^ 4))
  have t1 := norm_sub_le (harm (r ^ 4) k + m + k + 1) (2 * lambertSum (r ^ 4))
  have t2 := norm_add_le (harm (r ^ 4) k + m + k) 1
  have t3 := norm_add_le (harm (r ^ 4) k + m) k
  have t4 := norm_add_le (harm (r ^ 4) k) m
  rw [norm_one] at t2; rw [Complex.norm_natCast] at t3; rw [h1] at t4
  have t5 := hC k
  generalize ((|m| : ℤ) : ℝ) = M at *
  nlinarith [mul_nonneg hm hk, mul_nonneg h0 hm, mul_nonneg h0 hk, mul_nonneg hL hm, mul_nonneg hL hk,
    mul_nonneg h0 (mul_nonneg hm hk), mul_nonneg hL (mul_nonneg hm hk)]

end QOU.QCalculus.GaroufalidisWheelerConnection
