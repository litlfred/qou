import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.PochInfEqZero

/-!
# `GaroufalidisWheelerConnection`, step 92 of 111: `ellipticFactor_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 ellipticFactor_zero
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

/-- zeros of `ellipticFactor(y)` for the nome `r⁴` -/
theorem ellipticFactor_zero (_hr0 : r ≠ 0) (hr : ‖r‖ < 1) {y : ℂ} (_hy : y ≠ 0) (h : ellipticFactor (r ^ 4) y = 0) :
    ∃ n : ℤ, y * r ^ (4 * n) = 1 := by
  rcases mul_eq_zero.1 h with h | h
  · obtain ⟨n, hn⟩ := pochInf_eq_zero (norm_pow_four_lt hr) h
    exact ⟨n, by rw [← pow_four_zpow, zpow_natCast]; exact hn⟩
  · obtain ⟨n, hn⟩ := pochInf_eq_zero (norm_pow_four_lt hr) h
    refine ⟨-(n + 1 : ℕ), ?_⟩
    rw [mul_neg, zpow_neg, ← pow_four_zpow, zpow_natCast]
    have : y * ((r ^ 4) ^ (n + 1))⁻¹ = (r ^ 4 * y⁻¹ * (r ^ 4) ^ n)⁻¹ := by
      rw [mul_inv, mul_inv, inv_inv, pow_succ, mul_inv]; ring
    rw [this, hn, inv_one]

end QOU.QCalculus.GaroufalidisWheelerConnection
