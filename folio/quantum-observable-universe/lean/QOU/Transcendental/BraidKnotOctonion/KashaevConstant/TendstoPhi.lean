import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.EventuallyWinWSqGe

/-!
# `KashaevConstant`, step 20 of 37: `tendsto_phi`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_phi
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `Φ_N = N·e^{−N^{1/4}/2} → 0`. -/
theorem tendsto_phi :
    Tendsto (fun N : ℕ => (N : ℝ) * Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2))) atTop (𝓝 0) := by
  have h4 := (tendsto_pow_mul_exp_neg_atTop_nhds_zero 4).comp
    ((tendsto_id.atTop_div_const (by norm_num : (0 : ℝ) < 2)).comp
      ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 4)).comp tendsto_natCast_atTop_atTop))
  have h := h4.const_mul 16
  rw [mul_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  simp only [Function.comp_apply, id]
  have : ((N : ℝ) ^ ((1 : ℝ) / 4)) ^ 4 = N := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hNR.le]; norm_num
  rw [div_pow, this]; ring

end QOU.Knot.FigureEightVolume
