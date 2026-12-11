import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoSaddleAngle

/-!
# `KashaevConstant`, step 2 of 37: `tendsto_N_mul_gaussCoeff`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_N_mul_gaussCoeff
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `N·a_N → π√3`, `a_N` the Gaussian coefficient at the saddle. -/
theorem tendsto_N_mul_gaussCoeff :
    Tendsto (fun N : ℕ => (N : ℝ) * kashaevGaussCoeff N (5 * N / 6)) atTop
      (𝓝 (π * Real.sqrt 3)) := by
  have hc := (Real.continuous_cos.tendsto _).comp tendsto_saddleAngle
  have hs := (Real.continuous_sin.tendsto _).comp tendsto_saddleAngle
  rw [cos_five_pi_div_six] at hc
  rw [sin_five_pi_div_six] at hs
  have h := ((hc.div hs (by norm_num)).const_mul π).neg
  have hv : -(π * (-(Real.sqrt 3 / 2) / (1 / 2))) = π * Real.sqrt 3 := by ring
  rw [hv] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  simp only [Pi.div_apply, Function.comp_apply, kashaevGaussCoeff, saddleAngle]
  field_simp

end QOU.Knot.FigureEightVolume
