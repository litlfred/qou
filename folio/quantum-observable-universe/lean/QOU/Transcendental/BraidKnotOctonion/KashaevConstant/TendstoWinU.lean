import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.EventuallyBelowLe

/-!
# `KashaevConstant`, step 31 of 37: `tendsto_winU`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_winU
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-! ## Assembly -/

/-- The Gaussian model factor `G_N = e^{L²/a}·√(π/a)`. -/
noncomputable def winG (N : ℕ) : ℝ :=
  Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
    * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6))

/-- `X_N = 2e^{−π²/a}/(1 − e^{−π²/a})`. -/
noncomputable def winX (N : ℕ) : ℝ :=
  2 * Real.exp (-(π ^ 2 / kashaevGaussCoeff N (5 * N / 6)))
    / (1 - Real.exp (-(π ^ 2 / kashaevGaussCoeff N (5 * N / 6))))

/-- `s_N = √(a/π)`. -/
noncomputable def winS (N : ℕ) : ℝ := Real.sqrt (kashaevGaussCoeff N (5 * N / 6) / π)

/-- The relative-error bound `U_N`. -/
noncomputable def winU (N : ℕ) : ℝ :=
  (Real.exp (winB N) - 1)
      * (1 + winX N
          + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * (5 * winPhi N) * winS N)
    + (winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * (5 * winPhi N) * winS N)
    + (57 + 2 * winPhi N) * winS N

theorem tendsto_winU : Tendsto winU atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  have hB : Tendsto (fun N => Real.exp (winB N) - 1) atTop (𝓝 0) := by
    have := ((Real.continuous_exp.tendsto 0).comp tendsto_winB).sub_const 1
    simpa using this
  have hX : Tendsto winX atTop (𝓝 0) := by
    have he := Real.tendsto_exp_neg_atTop_nhds_zero.comp tendsto_pi_sq_div_gaussCoeff
    have := (he.const_mul 2).div ((tendsto_const_nhds (x := (1 : ℝ))).sub he)
      (by norm_num : (1 : ℝ) - 0 ≠ 0)
    convert this using 1
    all_goals first | (funext N; simp [winX, Function.comp]) | simp
  have hS : Tendsto winS atTop (𝓝 0) := by
    have := ((tendsto_gaussCoeff_zero.div_const π).sqrt)
    rw [zero_div, Real.sqrt_zero] at this
    exact this
  have hP : Tendsto winPhi atTop (𝓝 0) := tendsto_phi
  have hE : Tendsto (fun N : ℕ => Real.exp (kashaevTilt N (5 * N / 6) ^ 2
      / kashaevGaussCoeff N (5 * N / 6))) atTop (𝓝 1) := by
    have := (Real.continuous_exp.tendsto 0).comp tendsto_tilt_sq_div_gaussCoeff
    rw [Real.exp_zero] at this
    exact this
  have hT := (hE.mul (hP.const_mul 5)).mul hS
  have h := ((hB.mul (((tendsto_const_nhds (x := (1 : ℝ))).add hX).add hT)).add (hX.add hT)).add
    (((tendsto_const_nhds (x := (57 : ℝ))).add (hP.const_mul 2)).mul hS)
  rw [show (0 : ℝ) * (1 + 0 + 1 * (5 * 0) * 0) + (0 + 1 * (5 * 0) * 0) + (57 + 2 * 0) * 0 = 0
    by ring] at h
  exact h.congr fun N => by unfold winU; ring

end QOU.Knot.FigureEightVolume
