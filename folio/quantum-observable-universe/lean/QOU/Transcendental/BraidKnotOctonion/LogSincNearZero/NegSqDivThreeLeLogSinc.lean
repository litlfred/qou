import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.LogSincNonpos

/-!
# `LogSincNearZero`, step 2 of 12: `neg_sq_div_three_le_logSinc`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 neg_sq_div_three_le_logSinc
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`−x²/3 ≤ logSinc x` on `(0, 1]`.**

`sin x > x − x³/4` gives `sin x / x > 1 − x²/4 ≥ 3/4`, and
`log t ≥ 1 − 1/t = (t−1)/t` (the `log y ≤ y − 1` bound at `y = 1/t`) turns that
into `logSinc x ≥ −(x²/4)/(3/4) = −x²/3`. -/
theorem neg_sq_div_three_le_logSinc {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    -(x ^ 2 / 3) ≤ logSinc x := by
  have hxpi : x < π := lt_of_le_of_lt hx1 (by linarith [Real.two_le_pi])
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  set t : ℝ := Real.sin x / x with ht
  have htpos : 0 < t := by rw [ht]; positivity
  -- `t > 1 − x²/4 ≥ 3/4`
  have hcube : x - x ^ 3 / 4 < Real.sin x :=
    lt_of_le_of_lt (by nlinarith [pow_pos hx 3]) (Real.sin_gt_sub_cube hx)
  have htlb : 1 - x ^ 2 / 4 < t := by
    rw [ht, lt_div_iff₀ hx]
    nlinarith
  have ht34 : (3 : ℝ) / 4 ≤ t := by nlinarith [sq_nonneg x, hx1, hx]
  -- `log t = −log (1/t) ≥ −(1/t − 1)`
  have hinv : Real.log (1 / t) ≤ 1 / t - 1 :=
    Real.log_le_sub_one_of_pos (by positivity)
  have hlogneg : Real.log (1 / t) = -Real.log t := by
    rw [one_div, Real.log_inv]
  have hlow : 1 - 1 / t ≤ Real.log t := by
    rw [hlogneg] at hinv; linarith
  -- `1 − 1/t = (t−1)/t ≥ −(x²/4)/(3/4) = −x²/3`
  have hfrac : -(x ^ 2 / 3) ≤ 1 - 1 / t := by
    have hx2 : x ^ 2 ≤ 1 := by nlinarith
    have hpos : (0 : ℝ) < 1 + x ^ 2 / 3 := by positivity
    have hstep : (1 + x ^ 2 / 3) * (1 - x ^ 2 / 4) ≤ (1 + x ^ 2 / 3) * t :=
      mul_le_mul_of_nonneg_left (le_of_lt htlb) hpos.le
    have hbase : (1 : ℝ) ≤ (1 + x ^ 2 / 3) * (1 - x ^ 2 / 4) := by
      nlinarith [mul_nonneg (sq_nonneg x) (by linarith : (0 : ℝ) ≤ 1 - x ^ 2)]
    have h1t : 1 / t ≤ 1 + x ^ 2 / 3 := by
      rw [div_le_iff₀ htpos]
      linarith
    linarith
  -- and `logSinc x = log t`
  have hsplit : logSinc x = Real.log t := by
    simp only [logSinc, ht]
    rw [Real.log_div (ne_of_gt hsin) (ne_of_gt hx)]
  rw [hsplit]
  linarith

end QOU.Knot.FigureEightVolume
