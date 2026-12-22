import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaInv
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceNumPole
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ConnectionDefectQuasi

/-!
# `GaroufalidisWheelerConnection`, step 97 of 109: `connectionDefect_pole`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 connectionDefect_pole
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

/-- `connectionDefect` vanishes at every zero of the denominator. -/
theorem connectionDefect_pole (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {t : ℂ} (ht : t ≠ 0) (n : ℤ) : ∀ {l : ℂ}, l ≠ 0 →
    r ^ 2 * (t * l) ^ 2 * r ^ (4 * n) = 1 → connectionDefect r t l = 0 := by
  have hq := norm_pow_four_lt hr
  have z4 : r ^ (4 : ℤ) = r ^ 4 := zpow_natCast r 4
  induction n using Int.induction_on with
  | zero =>
    intro l hl h
    rw [mul_zero, zpow_zero, mul_one] at h
    have hε : (t * l * r) ^ 2 = 1 := by rw [mul_pow, mul_comm]; exact h
    have hx : t * l = t * l * r * r⁻¹ := by rw [mul_assoc _ r, mul_inv_cancel₀ hr0, mul_one]
    have hl' : l = t * l * r * r⁻¹ * t⁻¹ := by
      rw [← hx, mul_comm t l, mul_assoc, mul_inv_cancel₀ ht, mul_one]
    have e1 := laplaceNum_pole hr0 hr hε ht
    rw [← hl', ← hx] at e1
    have e2 : ellipticFactor (r ^ 4) (r ^ 2 * (t * l) ^ 2) = 0 := by
      rw [h]; unfold ellipticFactor; rw [pochInf_shift hq 1]; simp
    have e3 : t * l ^ 2 * (r ^ 2)⁻¹ = (r ^ 4)⁻¹ * t⁻¹ := by
      have h4 := mul_inv_cancel₀ (pow_ne_zero 4 hr0); have h2 := mul_inv_cancel₀ (pow_ne_zero 2 hr0)
      have ht' := mul_inv_cancel₀ ht
      have hh : t * l ^ 2 = (r ^ 2)⁻¹ * t⁻¹ := by
        calc t * l ^ 2 = (r ^ 2 * (t * l) ^ 2) * ((r ^ 2)⁻¹ * t⁻¹) * ((r ^ 2 * (r ^ 2)⁻¹) * (t * t⁻¹))⁻¹ := by
              rw [h2, ht', mul_one, inv_one, mul_one, h, one_mul]
              calc t * l ^ 2 = (r ^ 2 * (r ^ 2)⁻¹) * (t * t⁻¹) * (t * l ^ 2) := by rw [h2, ht']; ring
                _ = (r ^ 2 * (t * l) ^ 2) * ((r ^ 2)⁻¹ * t⁻¹) := by ring
                _ = _ := by rw [h, one_mul]
          _ = _ := by rw [h2, ht', h]; simp
      rw [hh, show (4:ℕ) = 2 + 2 from rfl, pow_add, mul_inv]; ring
    have e4 : jacobiTheta ((r ^ 4)⁻¹ * t⁻¹) (r ^ 4) = jacobiTheta t (r ^ 4) := by
      rw [jacobiTheta_div_q (inv_ne_zero ht) (pow_ne_zero 4 hr0) hq, theta_inv (pow_ne_zero 4 hr0) hq ht]
      linear_combination jacobiTheta t (r ^ 4) * inv_mul_cancel₀ ht
    unfold connectionDefect
    rw [e1, e2, e3, e4]; ring
  | succ n ih =>
    intro l hl h
    rw [← connectionDefect_quasi hr0 hr ht hl, ih (mul_ne_zero (pow_ne_zero 2 hr0) hl), mul_zero]
    rw [← h, mul_add, mul_one, zpow_add₀ hr0, z4]; ring
  | pred n ih =>
    intro l hl h
    have hl' : (r ^ 2)⁻¹ * l ≠ 0 := mul_ne_zero (inv_ne_zero (pow_ne_zero 2 hr0)) hl
    have hc : r ^ 2 * ((r ^ 2)⁻¹ * l) = l := mul_inv_cancel_left₀ (pow_ne_zero 2 hr0) l
    have h1 : connectionDefect r t ((r ^ 2)⁻¹ * l) = 0 := by
      refine ih hl' ?_
      rw [← h, show 4 * -(n : ℤ) = 4 * (-n - 1) + 4 by ring, zpow_add₀ hr0, z4]
      calc _ = r ^ 2 * (t * (r ^ 2 * ((r ^ 2)⁻¹ * l))) ^ 2 * r ^ (4 * (-(n : ℤ) - 1)) := by ring
        _ = _ := by rw [hc]
    rw [← connectionDefect_quasi hr0 hr ht hl', hc] at h1
    refine (mul_eq_zero.1 h1).resolve_left ?_
    exact mul_ne_zero (mul_ne_zero (pow_ne_zero 4 hr0) hl') (pow_ne_zero 2 (mul_ne_zero ht hl'))

end QOU.QCalculus.GaroufalidisWheelerConnection
