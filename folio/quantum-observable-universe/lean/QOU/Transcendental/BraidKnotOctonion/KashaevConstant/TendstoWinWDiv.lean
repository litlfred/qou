import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoZeroOfPowEightLe

/-!
# `KashaevConstant`, step 16 of 37: `tendsto_winW_div`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_winW_div
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem tendsto_winW_div : Tendsto (fun N : ℕ => (winW N : ℝ) / N) atTop (𝓝 0) := by
  refine tendsto_zero_of_pow_eight_le (fun N => by positivity) ?_
    (tendsto_const_div_pow (1 : ℝ) 3 (by norm_num))
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have h : ((QOU.Core.kashaevWindow N : ℕ) : ℝ) ^ 8 * (N : ℝ) ^ 3 ≤ (N : ℝ) ^ 8 := by
    exact_mod_cast QOU.Core.kashaevWindow_pow_mul_le N
  show ((QOU.Core.kashaevWindow N : ℝ) / N) ^ 8 ≤ 1 / (N : ℝ) ^ 3
  rw [div_pow, div_le_div_iff₀ (pow_pos hNR 8) (pow_pos hNR 3)]
  linarith

end QOU.Knot.FigureEightVolume
