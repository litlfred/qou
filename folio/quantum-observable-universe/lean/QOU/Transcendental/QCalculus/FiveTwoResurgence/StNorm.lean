import QOU.Transcendental.QCalculus.FiveTwoResurgence.HalfReg
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2ResFunEq
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerSeries

/-!
# The absolute value of the normalised integral

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 st_norm
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QOU.QCalculus.GaroufalidisWheelerSlash in
/-- **The absolute value of the normalised integral** in the open first quadrant: half that of the bilinear expression in the
series, with no further factor. -/
theorem st_norm {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G : ℂ → ℂ → ℂ} (hG : IsPower A D G) (m : ℤ) {b : ℂ}
    (hb : 0 < b.re) (hi : 0 < b.im) (hb1 : ‖b‖ < 1) :
    ‖st G m b‖ = ‖b ^ 2 * serTwo D 0 (e (b ^ 2)) 1 * jetZero A (e (-1 / b ^ 2)) (e (-1 / b ^ 2) ^ m) -
        2 * serOne D 0 (e (b ^ 2)) 1 * serOne A m (e (-1 / b ^ 2)) (e (-1 / b ^ 2) ^ m) +
        (b ^ 2)⁻¹ * jetZero D (e (b ^ 2)) 1 * serTwo A m (e (-1 / b ^ 2)) (e (-1 / b ^ 2) ^ m)‖ / 2 := by
  have pi := Real.pi_pos
  have h := coef2_resFun_eq hAD hA hD hb hi (m : ℂ) 0
  have e1 : e (0 * b ^ 2 - m) = 1 := by
    rw [zero_mul, zero_sub]; unfold e
    rw [exp_eq_one_iff]; exact ⟨-m, by push_cast; ring⟩
  have e2 : e (0 - m / b ^ 2) = e (-1 / b ^ 2) ^ m := by
    unfold e; rw [← exp_int_mul]; congr 1; ring
  rw [e1, e2, zero_mul, sub_zero] at h
  rw [st, isPower_series hAD hA hD hG hb hi hb1, h]
  generalize b ^ 2 * serTwo D 0 (e (b ^ 2)) 1 * jetZero A (e (-1 / b ^ 2)) (e (-1 / b ^ 2) ^ m) -
        2 * serOne D 0 (e (b ^ 2)) 1 * serOne A m (e (-1 / b ^ 2)) (e (-1 / b ^ 2) ^ m) +
        (b ^ 2)⁻¹ * jetZero D (e (b ^ 2)) 1 * serTwo A m (e (-1 / b ^ 2)) (e (-1 / b ^ 2) ^ m) = B
  have r := half_reg hb hi
  rw [show half b * (2 * Real.pi * ((2 * Real.pi * I) ^ 2 * regExtension b 0 ^ 3 / 2 * B)) =
    (half b * regExtension b 0 ^ 3) * ((2 * Real.pi) ^ 3 * I ^ 2 / 2 * B) by ring, norm_mul, r, norm_mul, norm_div, norm_mul,
    norm_pow, norm_pow, norm_mul, norm_I, Complex.norm_ofNat, norm_real, Real.norm_of_nonneg pi.le]
  field_simp
  try ring

end QOU.QCalculus.FiveTwoResurgence
