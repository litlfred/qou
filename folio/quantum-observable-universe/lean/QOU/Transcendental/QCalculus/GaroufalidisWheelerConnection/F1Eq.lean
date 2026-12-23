import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.FMinus1Eq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ConnectionDefectZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.LaplaceEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.M21Mul
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorNeOfDen

/-!
# `GaroufalidisWheelerConnection`, step 109 of 111: `f1_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 f1_eq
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

/-- The first row of `U = V M`: the Borel resummed solution is `−g₀₀ + M₂₁ g₀₁`. -/
theorem f1_eq {τ : ℂ} (hτ : 0 < τ.im) (z u : ℂ) (hD : M21Den z u τ ≠ 0)
    (ht : jacobiTheta (e z)⁻¹ (e τ) ≠ 0) (hl : jacobiTheta (e u) (e (τ / 2)) ≠ 0) :
    f1 z u τ = -g00 z τ + M21 z u τ * g01 z τ := by
  have qPochFin_eq : ∀ (q : ℂ) (k : ℕ), qPochFin q q k = qPoch q k := prod_one_sub_mul_pow
  have e_four : ∀ τ : ℂ, e τ = e (τ / 4) ^ 4 := fun τ =>
    ((addChar_pow eChar (τ / 4) 4).trans (congrArg e (by push_cast; ring))).symm
  have e_two : ∀ τ : ℂ, e (τ / 2) = e (τ / 4) ^ 2 := fun τ =>
    ((addChar_pow eChar (τ / 4) 2).trans (congrArg e (by push_cast; ring))).symm
  have hE := ellipticFactor_ne_of_den hτ z u hD
  have h1 := laplace_eq hτ z u hE
  have h2 := M21_mul hτ z u hD
  have h3 := connectionDefect_zero hτ z u
  have h4 := fMinus1_eq hτ ht
  have h5 : g00 z τ = inverseSquareSeries (e (τ / 4)) (e z)⁻¹ := by
    unfold g00 inverseSquareSeries
    refine tsum_congr fun k => ?_
    rw [e_four τ, pow_four_pow_tri, qPochFin_eq, div_eq_mul_inv, ← inv_pow (qPoch _ k)]
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  have hq := norm_pow_four_lt hr; have hq0 := pow_ne_zero 4 hr0
  have hz := e_ne_zero z
  have hQ := pochInf_ne_zero hq hq
  rw [e_four τ, theta_inv hq0 hq hz] at ht
  have h6 : e z * jacobiTheta (e z) (e (τ / 4) ^ 4) * g01 z τ =
      pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 4) ^ 2 * logSeries (e (τ / 4)) (e z) := by
    rw [← h4]
    unfold fMinus1
    rw [e_four τ, jacobiTheta_div_q hz hq0 hq]
    have : ∑' k : ℕ, (-1) ^ (k + 1) * (e (τ / 4) ^ 4) ^ (k * (k + 1) / 2) * cCoef (e (τ / 4) ^ 4) k * e z ^ k =
        -logSeries (e (τ / 4)) (e z) := by
      unfold logSeries
      rw [← tsum_neg]
      refine tsum_congr fun k => ?_
      rw [pow_four_pow_tri]; ring
    rw [this, div_mul_eq_mul_div, ← mul_div_assoc, div_eq_iff ht]
    change _ * (pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 4) ^ 2 * _) = _
    ring
  rw [e_two τ] at hl
  unfold f1
  rw [h5, e_two τ, e_four τ]
  change _ / (pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 4) ^ 2 * _) * _ = _
  unfold connectionDefect at h3
  rw [← h1] at h3
  rw [div_mul_eq_mul_div, div_eq_iff (mul_ne_zero (pow_ne_zero 2 hQ) hl)]
  refine mul_right_cancel₀ (mul_ne_zero (pow_ne_zero 2 hQ) hE) ?_
  generalize (∑' n : ℤ, laplaceTerm z u τ n) = L at *
  generalize pochInf (e (τ / 4) ^ 4) (e (τ / 4) ^ 4) = Q at *
  linear_combination Q ^ 2 * h3 - g01 z τ * h2 - (jacobiTheta (e z * e u) (e (τ / 4) ^ 2) *
        jacobiTheta (e z * e u ^ 2 * (e (τ / 4) ^ 2)⁻¹) (e (τ / 4) ^ 4)) * h6

end QOU.QCalculus.GaroufalidisWheelerConnection
