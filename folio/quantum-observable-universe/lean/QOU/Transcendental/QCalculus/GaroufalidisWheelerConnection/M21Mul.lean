import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormELt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaSplit
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DenFour

/-!
# `GaroufalidisWheelerConnection`, step 106 of 111: `M21_mul`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 M21_mul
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

/-- `M₂₁` cleared of denominators:
`M₂₁ (q;q)⁴ θ(λ;p) ellipticFactor(r²x²) = t θ(t;q) θ(x;p) θ(xλ/p;q)` -/
theorem M21_mul {τ : ℂ} (hτ : 0 < τ.im) (z u : ℂ) (hD : M21Den z u τ ≠ 0) :
    M21 z u τ * (pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 4) ^ 4 * (jacobiTheta (e u) (e (τ / 4) ^ 2) *
      ellipticFactor (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * (e z * e u) ^ 2))) =
      e z * jacobiTheta (e z) (e (τ / 4) ^ 4) * (jacobiTheta (e z * e u) (e (τ / 4) ^ 2) *
        jacobiTheta (e z * e u ^ 2 * (e (τ / 4) ^ 2)⁻¹) (e (τ / 4) ^ 4)) := by
  have e_neg' : ∀ x : ℂ, e (-x) = (e x)⁻¹ := AddChar.map_neg_eq_inv eChar
  have e_four : ∀ τ : ℂ, e τ = e (τ / 4) ^ 4 := fun τ =>
    ((addChar_pow eChar (τ / 4) 4).trans (congrArg e (by push_cast; ring))).symm
  have e_two : ∀ τ : ℂ, e (τ / 2) = e (τ / 4) ^ 2 := fun τ =>
    ((addChar_pow eChar (τ / 4) 2).trans (congrArg e (by push_cast; ring))).symm
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  have h4 := e_four τ
  have i1 : e (-τ / 4) = (e (τ / 4))⁻¹ := by rw [← e_neg']; congr 1; ring
  have i2 : e (-τ / 2) = (e (τ / 4) ^ 2)⁻¹ := by rw [← e_two, ← e_neg']; congr 1; ring
  have i4 : e (-τ) = (e (τ / 4) ^ 4)⁻¹ := by rw [← e_four, ← e_neg']
  have i6 : e (-3 * τ / 2) = (e (τ / 4) ^ 4)⁻¹ * (e (τ / 4) ^ 2)⁻¹ := by
    rw [← i4, ← i2, ← e_add]; congr 1; ring
  unfold M21
  rw [div_mul_eq_mul_div, div_eq_iff hD]
  unfold M21Num M21Den
  rw [i1, i2, i4, i6, h4]
  set r := e (τ / 4)
  have hq := norm_pow_four_lt hr; have hq0 := pow_ne_zero 4 hr0
  have ht := e_ne_zero z; have hl := e_ne_zero u
  set t := e z; set l := e u
  have hx := mul_ne_zero ht hl
  have h2i := inv_ne_zero (pow_ne_zero 2 hr0)
  have k2 := mul_inv_cancel₀ (pow_ne_zero 2 hr0)
  have f1 := den_four hr0 hr hx
  have f2 := jacobiTheta_div_q hl hq0 hq
  have f3 := jacobiTheta_div_q (mul_ne_zero hl h2i) hq0 hq
  have f4 := theta_split hr0 hr hl
  have f5 := theta_split hr0 hr hx
  have f6 := theta_shift hq0 hq ht
  rw [show (r ^ 4)⁻¹ * (r ^ 2)⁻¹ * l = (r ^ 4)⁻¹ * (l * (r ^ 2)⁻¹) by ring, f2, f3, f6]
  have hQ2 : pochInf (r ^ 4) (r ^ 4) ^ 2 ≠ 0 := pow_ne_zero _ (pochInf_ne_zero hq hq)
  refine mul_left_cancel₀ hQ2 ?_
  generalize pochInf (r ^ 4) (r ^ 4) = Q at *
  generalize pochInf (r ^ 2) (r ^ 2) = κ at *
  generalize ellipticFactor (r ^ 4) (r ^ 2 * (t * l) ^ 2) = E0 at *
  generalize jacobiTheta (r ^ 4 * t) (r ^ 4) = Tq at *
  generalize jacobiTheta (t * l) (r ^ 4) = X1 at *
  generalize jacobiTheta (t * l * (r ^ 2)⁻¹) (r ^ 4) = X2 at *
  generalize jacobiTheta (t * l ^ 2 * (r ^ 2)⁻¹) (r ^ 4) = Y at *
  generalize jacobiTheta l (r ^ 4) = L1 at *
  generalize jacobiTheta (l * (r ^ 2)⁻¹) (r ^ 4) = L2 at *
  generalize jacobiTheta l (r ^ 2) = L at *
  generalize jacobiTheta (t * l) (r ^ 2) = X at *
  generalize jacobiTheta (t * l * r) (r ^ 4) * jacobiTheta (-(t * l * r)) (r ^ 4) *
    jacobiTheta (t * l * r⁻¹) (r ^ 4) * jacobiTheta (-(t * l * r⁻¹)) (r ^ 4) = D4 at *
  linear_combination (-(Tq * X1 * X2 * Y * Q ^ 2 * L)) * f1 - (Tq * X1 * X2 * Y * D4 * r ^ 2 * (t * l) ^ 2) * f4 +
    (r ^ 4 * t ^ 2 * Tq * Y * D4 * l ^ 2 * (r ^ 2)⁻¹ * L1 * L2) * f5 +
    (r ^ 2 * κ * t ^ 2 * l ^ 2 * Tq * X1 * X2 * Y * D4 * L1 * L2) * k2

end QOU.QCalculus.GaroufalidisWheelerConnection
