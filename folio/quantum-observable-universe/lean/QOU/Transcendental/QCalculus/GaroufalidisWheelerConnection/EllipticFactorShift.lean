import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorMulQ

/-!
# `GaroufalidisWheelerConnection`, step 46 of 111: `ellipticFactor_shift`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 ellipticFactor_shift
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

/-- Quasi-periodicity of `ellipticFactor` under `y ↦ qⁿy`. -/
theorem ellipticFactor_shift (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (n : ℤ) : ∀ {y : ℂ}, y ≠ 0 →
    ellipticFactor (r ^ 4) y = (-y) ^ n * r ^ (2 * n ^ 2 - 2 * n) * ellipticFactor (r ^ 4) (y * r ^ (4 * n)) := by
  have hq := norm_pow_four_lt hr
  have h4 : r ^ 4 ≠ 0 := pow_ne_zero _ hr0
  have h4' : r ^ (4 : ℕ) = r ^ (4 : ℤ) := (zpow_natCast r 4).symm
  induction n using Int.induction_on with
  | zero => intro y hy; simp
  | succ n ih =>
    intro y hy
    have hy' : y * r ^ (4 * (n : ℤ)) ≠ 0 := mul_ne_zero hy (zpow_ne_zero _ hr0)
    rw [ih hy, ellipticFactor_mul_q h4 hq hy', mul_assoc y, h4', ← zpow_add₀ hr0,
      zpow_add₀ (neg_ne_zero.2 hy), zpow_one,
      show 2 * ((n : ℤ) + 1) ^ 2 - 2 * (n + 1) = (2 * (n : ℤ) ^ 2 - 2 * n) + 4 * n by ring,
      zpow_add₀ hr0 _ (4 * (n : ℤ)), show 4 * (n : ℤ) + 4 = 4 * (n + 1) by ring]
    ring
  | pred n ih =>
    intro y hy
    have hy' : y * r ^ (4 * (-(n : ℤ) - 1)) ≠ 0 := mul_ne_zero hy (zpow_ne_zero _ hr0)
    have h := ellipticFactor_mul_q h4 hq hy'
    rw [mul_assoc y, h4', ← zpow_add₀ hr0, show 4 * (-(n : ℤ) - 1) + 4 = 4 * -n by ring] at h
    rw [ih hy, ← h4'] at *
    rw [h, zpow_sub₀ (neg_ne_zero.2 hy), zpow_one,
      show 2 * (-(n : ℤ) - 1) ^ 2 - 2 * (-n - 1) = (2 * (-(n : ℤ)) ^ 2 - 2 * -n) - 4 * (-n - 1) by ring,
      zpow_sub₀ hr0 _ (4 * (-(n : ℤ) - 1))]
    have k1 : r ^ (4 * (-(n : ℤ) - 1)) ≠ 0 := zpow_ne_zero _ hr0
    generalize r ^ (4 * (-(n : ℤ) - 1)) = Z at *
    rw [div_eq_mul_inv, div_eq_mul_inv]
    calc _ = (-y) ^ (-(n:ℤ)) * r ^ (2 * (-(n:ℤ)) ^ 2 - 2 * -n) * ellipticFactor (r ^ 4) (y * r ^ (4 * -(n:ℤ))) := rfl
      _ = (-y) ^ (-(n:ℤ)) * ((-y)⁻¹ * -y) * (r ^ (2 * (-(n:ℤ)) ^ 2 - 2 * -n) * (Z⁻¹ * Z)) * ellipticFactor (r ^ 4) (y * r ^ (4 * -(n:ℤ))) := by
          rw [inv_mul_cancel₀ (neg_ne_zero.2 hy), inv_mul_cancel₀ k1]; ring
      _ = _ := by ring

end QOU.QCalculus.GaroufalidisWheelerConnection
