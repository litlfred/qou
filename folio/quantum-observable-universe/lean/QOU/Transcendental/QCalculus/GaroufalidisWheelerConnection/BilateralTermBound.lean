import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LogWeightBound

/-!
# `GaroufalidisWheelerConnection`, step 68 of 109: `bilateralTerm_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 bilateralTerm_bound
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

/-- A Gaussian bound for the terms of `bilateralSum`. -/
theorem bilateralTerm_bound (hr : ‖r‖ < 1) : ∃ C : ℝ, 0 ≤ C ∧ ∀ (m : ℤ) (k : ℕ), ‖bilateralTerm r m k‖ ≤
    C * ((|m| : ℤ) + 1) * ((k + 1) * ‖r ^ (4 * (k : ℤ) ^ 2 + (4 + 4 * m) * k + 0)‖) := by
  obtain ⟨C, h0, hC⟩ := logWeight_bound hr
  obtain ⟨K, h1, hK⟩ := exists_inv_bound (norm_pow_four_lt hr)
  refine ⟨C * K ^ 2, by positivity, fun m k => ?_⟩
  have hm : (0 : ℝ) ≤ (|m| : ℤ) := by exact_mod_cast abs_nonneg m
  unfold bilateralTerm
  rw [norm_mul, norm_mul, norm_pow, show 4 * (k : ℤ) ^ 2 + 4 * k + 4 * m * k =
    4 * (k : ℤ) ^ 2 + (4 + 4 * m) * k + 0 by ring]
  calc _ ≤ C * ((|m| : ℤ) + 1) * (k + 1) * (K ^ 2 * ‖r ^ (4 * (k : ℤ) ^ 2 + (4 + 4 * m) * k + 0)‖) := by
        gcongr
        · exact hC m k
        · exact hK k
    _ = _ := by ring

end QOU.QCalculus.GaroufalidisWheelerConnection
