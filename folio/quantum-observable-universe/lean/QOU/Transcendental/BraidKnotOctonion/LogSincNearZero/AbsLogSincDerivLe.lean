import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.HasDerivAtLogSinc

/-!
# `LogSincNearZero`, step 7 of 12: `abs_logSinc_deriv_le`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 abs_logSinc_deriv_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`|logSinc′ x| ≤ x` on `(0,1]`.**

`logSinc′ x = cos x/sin x − 1/x = (x cos x − sin x)/(x sin x)`, and the two
monotonicity bounds above pin the numerator between `−x² sin x` and `0`. -/
theorem abs_logSinc_deriv_le {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    |Real.cos x / Real.sin x - 1 / x| ≤ x := by
  have hxpi : x < π := lt_of_le_of_lt hx1 (by linarith [Real.two_le_pi])
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  have hden : 0 < x * Real.sin x := by positivity
  have hrw : Real.cos x / Real.sin x - 1 / x
      = (x * Real.cos x - Real.sin x) / (x * Real.sin x) := by
    field_simp
  rw [hrw, abs_div, abs_of_pos hden]
  rw [div_le_iff₀ hden]
  have hlo := sin_sub_mul_cos_pos_of_le_one hx hx1
  have hhi := sin_sub_mul_cos_lt hx hx1
  rw [abs_of_nonpos (by linarith)]
  nlinarith

end QOU.Knot.FigureEightVolume
