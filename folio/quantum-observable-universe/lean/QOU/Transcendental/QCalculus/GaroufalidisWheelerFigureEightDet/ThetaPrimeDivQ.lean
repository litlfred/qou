import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs

/-!
# `GaroufalidisWheelerFigureEightDet`, step 9 of 15: `thetaPrime_div_q`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 thetaPrime_div_q
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- `θ'(q⁻¹x) = −x (θ(x) + θ'(x))`. -/
theorem thetaPrime_div_q (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {x : ℂ} (hx : x ≠ 0) :
    thetaPrime (q⁻¹ * x) q = -x * (jacobiTheta x q + thetaPrime x q) := by
  obtain ⟨r, hr⟩ : ∃ r : ℂ, r ^ 4 = q := IsAlgClosed.exists_pow_nat_eq q (by norm_num)
  have hr0 : r ≠ 0 := by rintro rfl; exact hq0 (by rw [← hr]; norm_num)
  have hr1 : ‖r‖ < 1 := by
    rw [← hr, norm_pow] at hq
    exact lt_of_not_ge fun h => absurd hq (not_lt.2 (one_le_pow₀ h))
  have hs : Summable fun k : ℤ => (k : ℂ) * jacobiThetaTerm x q k := by
    refine Summable.of_norm_bounded
      (GaroufalidisWheelerConnection.summable_theta hr0 hr1 2 2 two_pos hx) fun k => ?_
    have e1 : r ^ (2 * k ^ 2 + 2 * k) = q ^ tri k := by
      rw [← hr, ← zpow_natCast, ← zpow_mul]; congr 1
      have := two_mul_tri k; push_cast; linear_combination -2 * this
    rw [norm_mul, norm_jacobiThetaTerm, norm_mul, e1, norm_zpow, norm_zpow]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    rw [Complex.norm_intCast, Nat.cast_natAbs, Int.cast_abs]
    linarith
  have hθ := jacobiThetaTerm_summable hx hq0 hq
  unfold thetaPrime jacobiTheta
  rw [← hθ.tsum_add hs, ← tsum_mul_left, ← (Equiv.addRight (1 : ℤ)).tsum_eq]
  refine tsum_congr fun k => ?_
  have h := congrArg Units.val
    (jacobiThetaTermField_div_q (Units.mk0 x hx) (Units.mk0 q hq0) k)
  have h' : jacobiThetaTerm (q⁻¹ * x) q (k + 1) = -x * jacobiThetaTerm x q k := by
    simpa [jacobiThetaTerm, jacobiThetaTermField] using h
  rw [Equiv.coe_addRight, h']; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
