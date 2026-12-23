import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorMulQ
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.M21Mul

/-!
# `GaroufalidisWheelerConnection`, step 107 of 111: `M21_shift`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 M21_shift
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

/-- `M₂₁(qt) = M₂₁(t)` -/
theorem M21_shift {τ : ℂ} (hτ : 0 < τ.im) (z u : ℂ) (hD : M21Den z u τ ≠ 0) (hD' : M21Den (z + τ) u τ ≠ 0)
    (hl : jacobiTheta (e u) (e (τ / 4) ^ 2) ≠ 0)
    (hE : ellipticFactor (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * (e z * e u) ^ 2) ≠ 0) :
    M21 (z + τ) u τ = M21 z u τ := by
  have e_four : ∀ τ : ℂ, e τ = e (τ / 4) ^ 4 := fun τ =>
    ((addChar_pow eChar (τ / 4) 4).trans (congrArg e (by push_cast; ring))).symm
  have a := M21_mul hτ z u hD
  have b := M21_mul hτ (z + τ) u hD'
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  rw [e_add, e_four τ] at b
  set r := e (τ / 4)
  have hq := norm_pow_four_lt hr; have hq0 := pow_ne_zero 4 hr0; have hp := norm_sq_lt hr
  have ht := e_ne_zero z; have hl0 := e_ne_zero u
  set t := e z; set l := e u
  have hx := mul_ne_zero ht hl0
  have h2i := inv_ne_zero (pow_ne_zero 2 hr0)
  have k2 := mul_inv_cancel₀ (pow_ne_zero 2 hr0)
  have g1 := theta_shift hq0 hq ht
  have g2 := theta_shift (pow_ne_zero 2 hr0) hp hx
  have g3 := theta_shift (pow_ne_zero 2 hr0) hp (mul_ne_zero (pow_ne_zero 2 hr0) hx)
  have g4 := theta_shift hq0 hq (mul_ne_zero (mul_ne_zero ht (pow_ne_zero 2 hl0)) h2i)
  have y0 : r ^ 2 * (t * l) ^ 2 ≠ 0 := mul_ne_zero (pow_ne_zero 2 hr0) (pow_ne_zero 2 hx)
  have g5 := ellipticFactor_mul_q hq0 hq y0
  have g6 := ellipticFactor_mul_q hq0 hq (mul_ne_zero y0 hq0)
  rw [show t * r ^ 4 * l = r ^ 2 * (r ^ 2 * (t * l)) by ring,
    show t * r ^ 4 * l ^ 2 * (r ^ 2)⁻¹ = r ^ 4 * (t * l ^ 2 * (r ^ 2)⁻¹) by ring,
    show r ^ 2 * (r ^ 2 * (r ^ 2 * (t * l))) ^ 2 = r ^ 2 * (t * l) ^ 2 * r ^ 4 * r ^ 4 by ring,
    mul_comm t (r ^ 4)] at b
  rw [g3] at g2; rw [g6] at g5
  rw [g1, g2, g4, g5] at a
  rw [g5] at hE
  have hE2 : ellipticFactor (r ^ 4) (r ^ 2 * (t * l) ^ 2 * r ^ 4 * r ^ 4) ≠ 0 := fun h => hE (by rw [h]; ring)
  have hQ : pochInf (r ^ 4) (r ^ 4) ^ 4 ≠ 0 := pow_ne_zero _ (pochInf_ne_zero hq hq)
  have w : r ^ 8 * (t * l) ^ 4 * (pochInf (r ^ 4) (r ^ 4) ^ 4 *
      (jacobiTheta l (r ^ 2) * ellipticFactor (r ^ 4) (r ^ 2 * (t * l) ^ 2 * r ^ 4 * r ^ 4))) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (pow_ne_zero 8 hr0) (pow_ne_zero 4 hx)) (mul_ne_zero hQ (mul_ne_zero hl hE2))
  refine mul_right_cancel₀ w ?_
  generalize pochInf (r ^ 4) (r ^ 4) = Q at *
  generalize ellipticFactor (r ^ 4) (r ^ 2 * (t * l) ^ 2 * r ^ 4 * r ^ 4) = E0 at *
  generalize jacobiTheta l (r ^ 2) = L at *
  generalize jacobiTheta (r ^ 4 * t) (r ^ 4) = Tq at *
  generalize jacobiTheta (r ^ 2 * (r ^ 2 * (t * l))) (r ^ 2) = X at *
  generalize jacobiTheta (r ^ 4 * (t * l ^ 2 * (r ^ 2)⁻¹)) (r ^ 4) = Y at *
  linear_combination (r ^ 8 * (t * l) ^ 4) * b - a - (r ^ 12 * t ^ 5 * l ^ 4 * Tq * X * Y) * k2

end QOU.QCalculus.GaroufalidisWheelerConnection
