import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.EventuallyGaussCoeffBounds

/-!
# `KashaevConstant`, step 27 of 37: `one_add_geom_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 one_add_geom_le
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `1 + 2e^{−x}/(1 − e^{−x}) ≤ 3 + 2/x` for `x > 0`. -/
theorem one_add_geom_le {x : ℝ} (hx : 0 < x) :
    1 + 2 * Real.exp (-x) / (1 - Real.exp (-x)) ≤ 3 + 2 / x := by
  have he := Real.add_one_le_exp x
  have hden := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 hx))
  have hm : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add]; simp
  have hpos := Real.exp_pos (-x)
  have key : 2 * Real.exp (-x) / (1 - Real.exp (-x)) ≤ 2 / x := by
    rw [div_le_div_iff₀ hden hx]
    nlinarith [mul_le_mul_of_nonneg_left he hpos.le]
  linarith

end QOU.Knot.FigureEightVolume
