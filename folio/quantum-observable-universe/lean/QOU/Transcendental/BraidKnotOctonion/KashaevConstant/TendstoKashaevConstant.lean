import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.OneDivSqrtSqrtThree

/-!
# `KashaevConstant`, step 36 of 37: `tendsto_kashaev_constant`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_kashaev_constant
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- **The 4₁ constant.** `⟨4₁⟩_N ∼ 3^{−1/4}·N^{3/2}·e^{N·Vol(4₁)/2π}`:
`⟨4₁⟩_N / (N·√N·e^{N·Vol(4₁)/2π}) → 3^{−1/4}`. -/
theorem tendsto_kashaev_constant :
    Tendsto (fun N : ℕ => kashaev N
        / ((N : ℝ) * Real.sqrt N * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))))
      atTop (𝓝 ((3 : ℝ) ^ (-(1 : ℝ) / 4))) := by
  rw [← one_div_sqrt_sqrt_three]
  have hE : Tendsto (fun N : ℕ => Real.exp (kashaevTilt N (5 * N / 6) ^ 2
      / kashaevGaussCoeff N (5 * N / 6))) atTop (𝓝 1) := by
    have := (Real.continuous_exp.tendsto 0).comp tendsto_tilt_sq_div_gaussCoeff
    rw [Real.exp_zero] at this
    exact this
  have h := ((tendsto_kashaev_div_model.mul tendsto_peak_ratio).mul hE).mul
    tendsto_sqrt_pi_div_gaussCoeff
  rw [one_mul, one_mul, one_mul] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have ha := gaussCoeff_pos hN
  have hs : 0 < Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6)) :=
    Real.sqrt_pos.mpr (by positivity)
  have hsN : 0 < Real.sqrt N := Real.sqrt_pos.mpr hNR
  unfold winG
  field_simp

end QOU.Knot.FigureEightVolume
