import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoPhi

/-!
# `KashaevConstant`, step 21 of 37: `quarter_le_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 quarter_le_sin
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-! ## The window hypotheses -/

theorem quarter_le_sin {x : ℝ} (h1 : 3 * π / 4 ≤ x) (h2 : x ≤ 11 * π / 12) :
    1 / 4 ≤ Real.sin x := by
  have hpi := Real.pi_gt_d2
  have hpi' := Real.pi_lt_d2
  have hy : Real.sin (π / 12) ≤ Real.sin (π - x) :=
    Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  rw [Real.sin_pi_sub] at hy
  have hc : π / 12 - (π / 12) ^ 3 / 4 < Real.sin (π / 12) :=
    lt_of_le_of_lt (by nlinarith [pow_pos (by positivity : (0:ℝ) < π / 12) 3])
      (Real.sin_gt_sub_cube (x := π / 12) (by positivity))
  have hcube : (π / 12) ^ 3 ≤ (0.27 : ℝ) ^ 3 :=
    pow_le_pow_left₀ (by positivity) (by linarith) 3
  norm_num at hcube
  linarith

end QOU.Knot.FigureEightVolume
