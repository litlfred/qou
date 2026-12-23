import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormELt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaInv
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.FMinus1SeriesEq

/-!
# `GaroufalidisWheelerConnection`, step 78 of 111: `fMinus1_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 fMinus1_eq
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

/-- The solution at `t = 0` divided by its theta factor is the logarithmic solution at `t = ∞`. -/
theorem fMinus1_eq {z τ : ℂ} (hτ : 0 < τ.im) (h : jacobiTheta (e z)⁻¹ (e τ) ≠ 0) :
    fMinus1 z τ = g01 z τ := by
  have e_four : ∀ τ : ℂ, e τ = e (τ / 4) ^ 4 := fun τ =>
    ((addChar_pow eChar (τ / 4) 4).trans (congrArg e (by push_cast; ring))).symm
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  have ht := e_ne_zero z
  obtain ⟨s1, s2, key⟩ := fMinus1_series_eq hr0 hr ht
  have h4 := e_four τ
  unfold fMinus1 g01
  rw [h4] at h ⊢
  set r := e (τ / 4)
  have hq := norm_pow_four_lt hr
  have hq0 : r ^ 4 ≠ 0 := pow_ne_zero _ hr0
  rw [jacobiTheta_div_q ht hq0 hq, ← theta_inv hq0 hq ht, div_mul_eq_mul_div, div_eq_iff h]
  change pochInf (r ^ 4) (r ^ 4) ^ 2 * _ = _
  rw [key]
  have hE : E1 (r ^ 4) = 1 - 4 * lambertSum (r ^ 4) := rfl
  have e1 : ∀ k : ℕ, (E1 (r ^ 4) / 2 - 1 / 2 - thetaPrime (e z)⁻¹ (r ^ 4) / jacobiTheta (e z)⁻¹ (r ^ 4) +
      harm (r ^ 4) k) * ((-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * (e z)⁻¹ ^ (k + 1)) =
      (harm (r ^ 4) k - 2 * lambertSum (r ^ 4)) *
        ((-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * (e z)⁻¹ ^ (k + 1)) -
      thetaPrime (e z)⁻¹ (r ^ 4) / jacobiTheta (e z)⁻¹ (r ^ 4) *
        ((-1) ^ k * (r ^ 4) ^ (k * (k + 1) / 2) / qPochFin (r ^ 4) (r ^ 4) k ^ 2 * (e z)⁻¹ ^ (k + 1)) := by
    intro k; rw [hE]; ring
  rw [tsum_congr e1, s1.tsum_sub (s2.mul_left _), tsum_mul_left, sub_mul, mul_right_comm (_ / _),
    div_mul_cancel₀ _ h]
  ring

end QOU.QCalculus.GaroufalidisWheelerConnection
