import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.WindowMem

/-!
# `KashaevConstant`, step 23 of 37: `tendsto_winB`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_winB
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- The constant `B_N` of the window bound. -/
noncomputable def winB (N : ℕ) : ℝ :=
  84 / (N : ℝ) ^ 2 + 16 * π ^ 2 * (winW N : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2)
    + 4 * π * (winW N : ℝ) / N + 16 * π ^ 2 * (winW N : ℝ) / (6 * (N : ℝ) ^ 2)

theorem tendsto_winB : Tendsto winB atTop (𝓝 0) := by
  have hN2 := (tendsto_const_div_pow (1 : ℝ) 2 (by norm_num))
  have hW1 := tendsto_winW_div
  have hW3 := tendsto_winW_cube_div
  have hN1 := tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ)
  have h := (((hN2.const_mul 84).add (hW3.const_mul (16 * π ^ 2 / 3))).add
    (hW1.const_mul (4 * π))).add ((hW1.mul hN1).const_mul (16 * π ^ 2 / 6))
  simp only [mul_zero, add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold winB; field_simp

end QOU.Knot.FigureEightVolume
