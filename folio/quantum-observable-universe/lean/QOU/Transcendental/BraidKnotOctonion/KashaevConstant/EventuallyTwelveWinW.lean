import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoWinWDiv

/-!
# `KashaevConstant`, step 17 of 37: `eventually_twelve_winW`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 eventually_twelve_winW
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- Eventually `12·(W + 1) ≤ N`. -/
theorem eventually_twelve_winW : ∀ᶠ N : ℕ in atTop, 12 * (winW N + 1) ≤ N := by
  have h := tendsto_winW_div.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 24))
  filter_upwards [h, eventually_ge_atTop 24] with N h1 hN
  have hNR : (24 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  have : (winW N : ℝ) ≤ N / 24 := by
    rw [div_lt_iff₀ hN0] at h1; linarith
  have h12 : ((12 * (winW N + 1) : ℕ) : ℝ) ≤ N := by push_cast; linarith
  exact_mod_cast h12

end QOU.Knot.FigureEightVolume
