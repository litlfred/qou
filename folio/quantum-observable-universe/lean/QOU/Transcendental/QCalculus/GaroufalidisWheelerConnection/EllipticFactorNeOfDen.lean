import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormELt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DenFour

/-!
# `GaroufalidisWheelerConnection`, step 108 of 111: `ellipticFactor_ne_of_den`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 ellipticFactor_ne_of_den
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

/-- The denominator of the Laplace sum is nonzero where that of `M₂₁` is. -/
theorem ellipticFactor_ne_of_den {τ : ℂ} (hτ : 0 < τ.im) (z u : ℂ) (hD : M21Den z u τ ≠ 0) :
    ellipticFactor (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * (e z * e u) ^ 2) ≠ 0 := by
  have e_neg' : ∀ x : ℂ, e (-x) = (e x)⁻¹ := AddChar.map_neg_eq_inv eChar
  have e_four : ∀ τ : ℂ, e τ = e (τ / 4) ^ 4 := fun τ =>
    ((addChar_pow eChar (τ / 4) 4).trans (congrArg e (by push_cast; ring))).symm
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  intro h0
  have h := den_four hr0 hr (mul_ne_zero (e_ne_zero z) (e_ne_zero u))
  rw [h0, mul_zero] at h
  have h1 := (mul_eq_zero.1 h).resolve_right (neg_ne_zero.2 (mul_ne_zero (pow_ne_zero 2 hr0)
    (pow_ne_zero 2 (mul_ne_zero (e_ne_zero z) (e_ne_zero u)))))
  refine hD ?_
  unfold M21Den
  rw [show e (-τ / 4) = (e (τ / 4))⁻¹ by rw [← e_neg']; congr 1; ring, e_four τ, h1, zero_mul, zero_mul]

end QOU.QCalculus.GaroufalidisWheelerConnection
