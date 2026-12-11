import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.EventuallyTwelveWinW

/-!
# `KashaevConstant`, step 18 of 37: `tendsto_winW_cube_div`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_winW_cube_div
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem tendsto_winW_cube_div : Tendsto (fun N : ℕ => (winW N : ℝ) ^ 3 / (N : ℝ) ^ 2) atTop (𝓝 0) := by
  refine tendsto_zero_of_pow_eight_le (fun N => by positivity) ?_
    (tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ))
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have h8 : ((winW N : ℕ) : ℝ) ^ 8 ≤ (N : ℝ) ^ 5 := by
    exact_mod_cast QOU.Core.kashaevWindow_pow_le N
  have h24 : ((winW N : ℝ) ^ 8) ^ 3 ≤ ((N : ℝ) ^ 5) ^ 3 := pow_le_pow_left₀ (by positivity) h8 3
  have e : ((winW N : ℝ) ^ 3 / (N : ℝ) ^ 2) ^ 8 = ((winW N : ℝ) ^ 8) ^ 3 / (N : ℝ) ^ 16 := by
    rw [div_pow]; ring
  rw [e, div_le_div_iff₀ (by positivity) hNR]
  nlinarith [pow_pos hNR 16, pow_pos hNR 15]

end QOU.Knot.FigureEightVolume
