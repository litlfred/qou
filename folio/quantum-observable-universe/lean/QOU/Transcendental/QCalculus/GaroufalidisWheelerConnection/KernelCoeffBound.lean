import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.CCoefBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt

/-!
# `GaroufalidisWheelerConnection`, step 16 of 109: `kernelCoeff_bound`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelCoeff_bound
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

/-- The coefficients of `kernelSeries` decay like a Gaussian. -/
theorem kernelCoeff_bound (hr : ‖r‖ < 1) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ k, ‖kernelCoeff r k‖ ≤ C * (‖r‖ ^ (k ^ 2) * 2 ^ k) := by
  obtain ⟨K, h0, hK⟩ := cCoef_bound (norm_pow_four_lt hr)
  refine ⟨K, h0, fun k => ?_⟩
  unfold kernelCoeff
  rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow]
  have h1 : ‖r‖ ^ (k ^ 2 + k) ≤ ‖r‖ ^ (k ^ 2) :=
    pow_le_pow_of_le_one (norm_nonneg _) hr.le (Nat.le_add_right _ _)
  have h2 : ((k : ℝ) + 1) ≤ 2 ^ k := by exact_mod_cast Nat.lt_two_pow_self (n := k)
  calc ‖r‖ ^ (k ^ 2 + k) * ‖cCoef (r ^ 4) k‖ ≤ ‖r‖ ^ (k ^ 2) * (K * (k + 1)) := by
        gcongr; exact hK k
    _ ≤ ‖r‖ ^ (k ^ 2) * (K * 2 ^ k) := by gcongr
    _ = _ := by ring

end QOU.QCalculus.GaroufalidisWheelerConnection
