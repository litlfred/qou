import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.HasDerivAtLogSincDeriv

/-!
# `LogSincNearZero`, step 9 of 12: `abs_logSinc_deriv2_le`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 abs_logSinc_deriv2_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`|logSinc″ x| ≤ 1` on `(0,1]`.**

`logSinc″ x = (sin²x − x²)/(x²sin²x)`, and `sin x < x`, `sin x > x − x³/4` give
`x² − sin²x ≤ x⁴/2` and `x²sin²x ≥ 9x⁴/16`, so the quotient is at most `8/9`. -/
theorem abs_logSinc_deriv2_le {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    |1 / x ^ 2 - 1 / Real.sin x ^ 2| ≤ 1 := by
  have hxpi : x < π := lt_of_le_of_lt hx1 (by linarith [Real.two_le_pi])
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  have hlt : Real.sin x < x := Real.sin_lt hx
  have hcube : x - x ^ 3 / 4 < Real.sin x :=
    lt_of_le_of_lt (by nlinarith [pow_pos hx 3]) (Real.sin_gt_sub_cube hx)
  have hx3 : x ^ 3 ≤ x := by
    nlinarith [mul_nonneg hx.le (by nlinarith : (0 : ℝ) ≤ 1 - x ^ 2)]
  have hlb : 3 * x / 4 ≤ Real.sin x := by linarith
  have hden0 : 0 < x ^ 2 * Real.sin x ^ 2 := by positivity
  have hrw : 1 / x ^ 2 - 1 / Real.sin x ^ 2
      = (Real.sin x ^ 2 - x ^ 2) / (x ^ 2 * Real.sin x ^ 2) := by
    field_simp
  rw [hrw, abs_div, abs_of_pos hden0, div_le_one hden0]
  have hnumneg : Real.sin x ^ 2 - x ^ 2 ≤ 0 := by
    nlinarith [mul_pos (sub_pos.mpr hlt) (by linarith : (0 : ℝ) < x + Real.sin x)]
  rw [abs_of_nonpos hnumneg]
  -- `x² − sin²x ≤ x⁴/2 ≤ (9/16)x⁴ ≤ x²sin²x`
  have hd1 : x - Real.sin x < x ^ 3 / 4 := by linarith
  have hd2 : x + Real.sin x < 2 * x := by linarith
  have hnum : x ^ 2 - Real.sin x ^ 2 ≤ x ^ 4 / 2 := by
    nlinarith [hd1, hd2, hx, hsin, sub_pos.mpr hlt]
  have hsin2 : 9 * x ^ 2 / 16 ≤ Real.sin x ^ 2 := by nlinarith [hlb, hx]
  have hden : 9 * x ^ 4 / 16 ≤ x ^ 2 * Real.sin x ^ 2 := by
    nlinarith [hsin2, sq_nonneg x, hx]
  linarith [pow_nonneg hx.le 4]

end QOU.Knot.FigureEightVolume
