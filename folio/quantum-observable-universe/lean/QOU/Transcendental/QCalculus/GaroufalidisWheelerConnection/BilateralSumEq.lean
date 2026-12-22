import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.CCoefRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.CAsymp
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BilateralSumRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BilateralSumAsymp
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SecondOrderZero

/-!
# `GaroufalidisWheelerConnection`, step 73 of 109: `bilateralSum_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 bilateralSum_eq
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

/-- `d_m = (q;q)_∞² c_m` for `m ≥ 0` and `0` for `m < 0` -/
theorem bilateralSum_eq (hr0 : r ≠ 0) (hr : ‖r‖ < 1) :
    (∀ m : ℕ, bilateralSum r m = pochInf (r ^ 4) (r ^ 4) ^ 2 * cCoef (r ^ 4) m) ∧
      ∀ m : ℕ, bilateralSum r (-(m + 1 : ℕ)) = 0 := by
  have hq := norm_pow_four_lt hr
  set w : ℕ → ℂ := fun m => bilateralSum r m - pochInf (r ^ 4) (r ^ 4) ^ 2 * cCoef (r ^ 4) m with hw
  have hrec : ∀ m, w (m + 2) - 2 * w (m + 1) + w m = (r ^ 4) ^ (m + 2) * w (m + 2) := by
    intro m
    have h := bilateralSum_rec hr0 hr (m + 2 : ℕ)
    have c := (cCoef_rec hq m).1
    rw [show ((m + 2 : ℕ) : ℤ) - 1 = (m + 1 : ℕ) by push_cast; ring,
      show ((m + 2 : ℕ) : ℤ) - 2 = (m : ℕ) by push_cast; ring, ← pow_four_zpow, zpow_natCast] at h
    simp only [hw]
    linear_combination h - pochInf (r ^ 4) (r ^ 4) ^ 2 * c
  have hw0 : Tendsto w atTop (𝓝 0) := by
    have := (bilateralSum_asymp hr0 hr).sub (c_asymp hq)
    rw [sub_zero] at this
    refine this.congr fun m => ?_
    simp only [hw]; ring
  have hall : ∀ m, w m = 0 := second_order_zero hq hrec hw0
  have hdn : ∀ m : ℕ, bilateralSum r m = pochInf (r ^ 4) (r ^ 4) ^ 2 * cCoef (r ^ 4) m := fun m =>
    sub_eq_zero.1 (hall m)
  refine ⟨hdn, ?_⟩
  have h1 : bilateralSum r (-1) = 0 := by
    have h := bilateralSum_rec hr0 hr 1
    have c := (cCoef_rec hq 0).2
    have a0 := hdn 0; have a1 := hdn 1
    simp only [Nat.cast_zero, Nat.cast_one] at a0 a1
    rw [show (1 : ℤ) - 1 = 0 by ring, show (1 : ℤ) - 2 = -1 by ring, a0, a1, mul_one,
      show r ^ (4 : ℤ) = r ^ 4 from zpow_natCast r 4] at h
    linear_combination h - pochInf (r ^ 4) (r ^ 4) ^ 2 * c
  have h2 : bilateralSum r (-2) = 0 := by
    have h := bilateralSum_rec hr0 hr 0
    rw [show (0 : ℤ) - 1 = -1 by ring, show (0 : ℤ) - 2 = -2 by ring, h1] at h
    simpa using h
  have : ∀ m : ℕ, bilateralSum r (-(m + 1 : ℕ)) = 0 ∧ bilateralSum r (-(m + 2 : ℕ)) = 0 := by
    intro m
    induction m with
    | zero => exact ⟨by simpa using h1, by simpa using h2⟩
    | succ m ih =>
      refine ⟨ih.2, ?_⟩
      have h := bilateralSum_rec hr0 hr (-(m + 1 : ℕ))
      rw [show -((m + 1 : ℕ) : ℤ) - 1 = -(m + 2 : ℕ) by push_cast; ring,
        show -((m + 1 : ℕ) : ℤ) - 2 = -(m + 1 + 2 : ℕ) by push_cast; ring, ih.1, ih.2] at h
      simpa using h
  exact fun m => (this m).1

end QOU.QCalculus.GaroufalidisWheelerConnection
