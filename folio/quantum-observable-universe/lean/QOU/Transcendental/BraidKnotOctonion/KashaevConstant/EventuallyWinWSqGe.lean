import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoWinWCubeDiv

/-!
# `KashaevConstant`, step 19 of 37: `eventually_winW_sq_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 eventually_winW_sq_ge
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `W(W+1)/N ≥ N^{1/4}/2` eventually. -/
theorem eventually_winW_sq_ge :
    ∀ᶠ N : ℕ in atTop, (N : ℝ) ^ ((1 : ℝ) / 4) / 2 ≤ (winW N : ℝ) * (winW N + 1) / N := by
  have hbig : Tendsto (fun N : ℕ => (N : ℝ) ^ ((5 : ℝ) / 8)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop
  filter_upwards [hbig.eventually_ge_atTop 2, eventually_gt_atTop 0] with N h2 hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  set r := (N : ℝ) ^ ((5 : ℝ) / 8) with hr
  have hr8 : r ^ 8 = (N : ℝ) ^ 5 := by
    rw [hr, ← Real.rpow_natCast, ← Real.rpow_mul hNR.le, ← Real.rpow_natCast (N : ℝ) 5]; norm_num
  have hW1 : r < winW N + 1 := by
    by_contra hcon; push_neg at hcon
    have h1 : ((winW N : ℝ) + 1) ^ 8 ≤ r ^ 8 := pow_le_pow_left₀ (by positivity) hcon 8
    have h2 : ((winW N + 1 : ℕ) : ℝ) ^ 8 > (N : ℝ) ^ 5 := by
      exact_mod_cast QOU.Core.lt_kashaevWindow_succ_pow N
    push_cast at h2; linarith
  have hW0 : r / 2 ≤ (winW N : ℝ) := by linarith
  have hsq : r * r = (N : ℝ) ^ ((1 : ℝ) / 4) * N := by
    rw [hr, ← Real.rpow_add hNR, ← Real.rpow_add_one hNR.ne']; norm_num
  rw [le_div_iff₀ hNR]
  have : r * r / 2 ≤ (winW N : ℝ) * (winW N + 1) := by
    have := mul_le_mul hW0 hW1.le (by positivity) (by positivity)
    linarith
  nlinarith

end QOU.Knot.FigureEightVolume
