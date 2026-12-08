import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.GaussCoeffPos

/-!
# `KashaevConstant`, step 4 of 37: `tendsto_gaussCoeff_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_gaussCoeff_zero
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem tendsto_gaussCoeff_zero :
    Tendsto (fun N : ℕ => kashaevGaussCoeff N (5 * N / 6)) atTop (𝓝 0) := by
  have h := tendsto_N_mul_gaussCoeff.mul (tendsto_const_div_atTop_nhds_zero_nat 1)
  rw [mul_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  field_simp

end QOU.Knot.FigureEightVolume
