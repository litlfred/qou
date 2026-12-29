import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormPowFourLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormSqLt

/-!
# `GaroufalidisWheelerConnection`, step 88 of 111: `theta_split`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 theta_split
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

/-- `θ(s; p) (q;q)² = (p;p) θ(s; q) θ(s/p; q)` for `q = p²` -/
theorem theta_split (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {s : ℂ} (hs : s ≠ 0) :
    jacobiTheta s (r ^ 2) * pochInf (r ^ 4) (r ^ 4) ^ 2 =
      pochInf (r ^ 2) (r ^ 2) * (jacobiTheta s (r ^ 4) * jacobiTheta (s * (r ^ 2)⁻¹) (r ^ 4)) := by
  have hq := norm_pow_four_lt hr; have hp := norm_sq_lt hr
  have h2 : ∀ y : ℂ, pochInf (r ^ 2) y = pochInf (r ^ 4) y * pochInf (r ^ 4) (r ^ 2 * y) := by
    intro y
    have m := MathlibExt.QPochhammerTheta.qPochInf_multipliable y hp
    have i0 : Function.Injective fun k : ℕ => 2 * k := fun a b h => by simpa using h
    have m1 := MathlibExt.QPochhammerTheta.qPochInf_multipliable y hq
    have m2 := MathlibExt.QPochhammerTheta.qPochInf_multipliable (r ^ 2 * y) hq
    unfold pochInf
    symm
    have e := (HasProd.even_mul_odd (f := fun n : ℕ => 1 - y * (r ^ 2) ^ n)
      (m1.hasProd.congr_fun fun n => by (try dsimp only); ring) (m2.hasProd.congr_fun fun n => by (try dsimp only); ring)).tprod_eq
    exact e.symm
  have hs' : s * (r ^ 2)⁻¹ ≠ 0 := mul_ne_zero hs (inv_ne_zero (pow_ne_zero 2 hr0))
  rw [theta_product (pow_ne_zero 2 hr0) hp hs, theta_product (pow_ne_zero 4 hr0) hq hs, theta_product (pow_ne_zero 4 hr0) hq hs', h2 (r ^ 2 * s), h2 s⁻¹,
    mul_inv, inv_inv, show r ^ 4 * (s * (r ^ 2)⁻¹) = r ^ 2 * s by
      rw [show (4:ℕ) = 2 + 2 from rfl, pow_add]
      calc _ = r ^ 2 * s * (r ^ 2 * (r ^ 2)⁻¹) := by ring
        _ = _ := by rw [mul_inv_cancel₀ (pow_ne_zero 2 hr0), mul_one],
    show r ^ 2 * (r ^ 2 * s) = r ^ 4 * s by ring, mul_comm s⁻¹ (r ^ 2)]
  ring

end QOU.QCalculus.GaroufalidisWheelerConnection
