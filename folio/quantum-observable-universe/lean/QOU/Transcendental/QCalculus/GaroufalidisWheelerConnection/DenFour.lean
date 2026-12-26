import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct

/-!
# `GaroufalidisWheelerConnection`, step 105 of 111: `den_four`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 den_four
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

/-- `θ(xr)θ(-xr)θ(x/r)θ(-x/r) · (-r²x²) = (q;q)⁴ ellipticFactor(r²x²)` -/
theorem den_four (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {x : ℂ} (hx : x ≠ 0) :
    jacobiTheta (x * r) (r ^ 4) * jacobiTheta (-(x * r)) (r ^ 4) * jacobiTheta (x * r⁻¹) (r ^ 4) *
      jacobiTheta (-(x * r⁻¹)) (r ^ 4) * (-(r ^ 2 * x ^ 2)) =
      pochInf (r ^ 4) (r ^ 4) ^ 4 * ellipticFactor (r ^ 4) (r ^ 2 * x ^ 2) := by
  have hq := norm_pow_four_lt hr; have hq0 := pow_ne_zero 4 hr0
  have hq8 : ‖r ^ 8‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hr (by norm_num)
  have hsq : ∀ y : ℂ, pochInf (r ^ 4) y * pochInf (r ^ 4) (-y) = pochInf (r ^ 8) (y ^ 2) := by
    intro y
    unfold pochInf
    rw [← (MathlibExt.QPochhammerTheta.qPochInf_multipliable y hq).tprod_mul
      (MathlibExt.QPochhammerTheta.qPochInf_multipliable (-y) hq)]
    exact tprod_congr fun n => by ring
  have h2 : ∀ y : ℂ, pochInf (r ^ 4) y = pochInf (r ^ 8) y * pochInf (r ^ 8) (r ^ 4 * y) := by
    intro y
    have m1 := MathlibExt.QPochhammerTheta.qPochInf_multipliable y hq8
    have m2 := MathlibExt.QPochhammerTheta.qPochInf_multipliable (r ^ 4 * y) hq8
    unfold pochInf
    exact (HasProd.even_mul_odd (f := fun n : ℕ => 1 - y * (r ^ 4) ^ n)
      (m1.hasProd.congr_fun fun n => by (try dsimp only); ring) (m2.hasProd.congr_fun fun n => by (try dsimp only); ring)).tprod_eq
  have k := mul_inv_cancel₀ hr0
  have ki := mul_inv_cancel₀ hx
  have p1 : pochInf (r ^ 4) (r ^ 4 * (x * r)) * pochInf (r ^ 4) (r ^ 4 * -(x * r)) *
      (pochInf (r ^ 4) (r ^ 4 * (x * r⁻¹)) * pochInf (r ^ 4) (r ^ 4 * -(x * r⁻¹))) = pochInf (r ^ 4) (r ^ 6 * x ^ 2) := by
    rw [mul_neg, mul_neg, hsq, hsq, h2 (r ^ 6 * x ^ 2), mul_comm (pochInf (r ^ 8) _)]
    congr 2
    · linear_combination (r ^ 6 * x ^ 2 * (r * r⁻¹ + 1)) * k
    · ring
  have p2 : pochInf (r ^ 4) (x * r)⁻¹ * pochInf (r ^ 4) (-(x * r))⁻¹ *
      (pochInf (r ^ 4) (x * r⁻¹)⁻¹ * pochInf (r ^ 4) (-(x * r⁻¹))⁻¹) = pochInf (r ^ 4) (r ^ 2 * x ^ 2)⁻¹ := by
    rw [inv_neg, inv_neg, hsq, hsq, h2 (r ^ 2 * x ^ 2)⁻¹]
    congr 2
    · rw [inv_pow, mul_pow, mul_comm]
    · rw [mul_inv, mul_inv, inv_inv, ← inv_pow, ← inv_pow]
      linear_combination (-(r ^ 2 * x⁻¹ ^ 2) * (r * r⁻¹ + 1)) * k
  have s1 := pochInf_shift hq (r ^ 2 * x ^ 2)
  have s2 := pochInf_shift hq (r ^ 2 * x ^ 2)⁻¹
  have hy0 : r ^ 2 * x ^ 2 ≠ 0 := mul_ne_zero (pow_ne_zero 2 hr0) (pow_ne_zero 2 hx)
  have ky := mul_inv_cancel₀ hy0
  rw [show r ^ 2 * x ^ 2 * r ^ 4 = r ^ 6 * x ^ 2 by ring, ← p1] at s1
  rw [← p2] at s2
  have xr : x * r ≠ 0 := mul_ne_zero hx hr0
  have xr' : x * r⁻¹ ≠ 0 := mul_ne_zero hx (inv_ne_zero hr0)
  unfold ellipticFactor
  rw [theta_product hq0 hq xr, theta_product hq0 hq (neg_ne_zero.2 xr), theta_product hq0 hq xr', theta_product hq0 hq (neg_ne_zero.2 xr'),
    s1, mul_comm (r ^ 4) (r ^ 2 * x ^ 2)⁻¹]
  generalize pochInf (r ^ 4) (r ^ 4 * (x * r)) = a1 at *
  generalize pochInf (r ^ 4) (r ^ 4 * -(x * r)) = a2 at *
  generalize pochInf (r ^ 4) (r ^ 4 * (x * r⁻¹)) = a3 at *
  generalize pochInf (r ^ 4) (r ^ 4 * -(x * r⁻¹)) = a4 at *
  generalize pochInf (r ^ 4) (x * r)⁻¹ = b1 at *
  generalize pochInf (r ^ 4) (-(x * r))⁻¹ = b2 at *
  generalize pochInf (r ^ 4) (x * r⁻¹)⁻¹ = b3 at *
  generalize pochInf (r ^ 4) (-(x * r⁻¹))⁻¹ = b4 at *
  generalize pochInf (r ^ 4) ((r ^ 2 * x ^ 2)⁻¹ * r ^ 4) = c at *
  generalize pochInf (r ^ 4) (r ^ 4) = Q at *
  linear_combination (-(r ^ 2 * x ^ 2) * a1 * a2 * a3 * a4 * Q ^ 4) * s2 + (a1 * a2 * a3 * a4 * Q ^ 4 * c) * ky

end QOU.QCalculus.GaroufalidisWheelerConnection
