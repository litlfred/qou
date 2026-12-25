import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs

/-!
# `GaroufalidisWheelerFigureEightDet`, step 3 of 15: `summable_g`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 summable_g
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- Both series converge everywhere. -/
theorem summable_g (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (x : ℂ) :
    (Summable fun k => gCoef q k * x ^ k) ∧ Summable fun k => harm q k * gCoef q k * x ^ k := by
  rcases eq_or_ne x 0 with rfl | hx
  · constructor <;>
    exact summable_of_ne_finset_zero (s := {0}) fun k hk => by
      rw [zero_pow (by simpa using hk), mul_zero]
  obtain ⟨r, hr⟩ : ∃ r : ℂ, r ^ 4 = q := IsAlgClosed.exists_pow_nat_eq q (by norm_num)
  have hr0 : r ≠ 0 := by rintro rfl; exact hq0 (by rw [← hr]; norm_num)
  have hr1 : ‖r‖ < 1 := by
    rw [← hr, norm_pow] at hq
    exact lt_of_not_ge fun h => absurd hq (not_lt.2 (one_le_pow₀ h))
  obtain ⟨s1, s2, -⟩ := fMinus1_series_eq hr0 hr1 (inv_ne_zero hx)
  rw [hr, inv_inv] at s1 s2
  have s3 := s2.mul_right x⁻¹
  have s4 := (s1.add (s2.mul_left (2 *
    QOU.QCalculus.GaroufalidisWheelerConnection.lambertSum q))).mul_right x⁻¹
  constructor
  · refine s3.congr fun k => ?_
    unfold gCoef; field_simp; ring
  · refine s4.congr fun k => ?_
    unfold gCoef; field_simp; ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
