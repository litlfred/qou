import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.AbsGaussTiltLe

/-!
# `KashaevConstant`, step 8 of 37: `tendsto_tilt_sq_div_gaussCoeff`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_tilt_sq_div_gaussCoeff
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `L_N²/a_N → 0`. -/
theorem tendsto_tilt_sq_div_gaussCoeff :
    Tendsto (fun N : ℕ => kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
      atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  -- bound: L²/a ≤ (8π)²/N² / a = (4π)² / (N · (N a))
  have hNa := tendsto_N_mul_gaussCoeff
  have hlim : Tendsto (fun N : ℕ => (8 * π) ^ 2 / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6))
      * (1 / (N : ℝ))) atTop (𝓝 0) := by
    have := (hNa.inv₀ (by positivity)).const_mul ((8 * π) ^ 2)
    have h2 := this.mul (tendsto_const_div_atTop_nhds_zero_nat 1)
    rw [mul_zero] at h2
    exact h2.congr fun N => by simp [div_eq_mul_inv]
  refine squeeze_zero' ?_ ?_ hlim
  · filter_upwards [eventually_ge_atTop 6] with N hN
    exact div_nonneg (sq_nonneg _) (gaussCoeff_pos hN).le
  · filter_upwards [eventually_ge_atTop 12] with N hN
    have ha := gaussCoeff_pos (N := N) (by omega)
    have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have hL := abs_gaussTilt_le hN
    have hsq : kashaevTilt N (5 * N / 6) ^ 2 ≤ (8 * π / N) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hL 2
    calc kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6)
        ≤ (8 * π / N) ^ 2 / kashaevGaussCoeff N (5 * N / 6) :=
          div_le_div_of_nonneg_right hsq ha.le
      _ = (8 * π) ^ 2 / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6)) * (1 / (N : ℝ)) := by
          field_simp

end QOU.Knot.FigureEightVolume
