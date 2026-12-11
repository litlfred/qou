import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoBandCentreSubLog

/-!
# `KashaevConstant`, step 14 of 37: `tendsto_peak_ratio`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_peak_ratio
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- **The peak**: `g_{k*} / (N·e^{N·Vol/2π}) → 1`. -/
theorem tendsto_peak_ratio :
    Tendsto (fun N : ℕ => kashaevProd N (5 * N / 6) / ((N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))))
      atTop (𝓝 1) := by
  -- the log of the ratio tends to 0
  have hd : Tendsto (fun N : ℕ => Real.log (kashaevProd N (5 * N / 6))
      - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N)) atTop (𝓝 0) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have hb := tendsto_bandPeakErr.add (tendsto_bandCentre_sub_log.norm)
    rw [norm_zero, add_zero] at hb
    refine squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _) ?_ hb
    filter_upwards [eventually_ge_atTop 6] with N hN
    have hp := abs_log_peak_sub_vol_le hN
    simp only [Real.norm_eq_abs, sub_zero]
    calc |Real.log (kashaevProd N (5 * N / 6)) - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N)|
        = |(Real.log (kashaevProd N (5 * N / 6)) - ((N : ℝ) * VOL_4_1 / (2 * π) + bandCentre N))
            + (bandCentre N - Real.log N)| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (by linarith)
  have he := (Real.continuous_exp.tendsto 0).comp hd
  rw [Real.exp_zero] at he
  refine he.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  simp only [Function.comp_apply]
  rw [Real.exp_sub, Real.exp_log hg, Real.exp_add, Real.exp_log hNR, mul_comm (Real.exp _)]

end QOU.Knot.FigureEightVolume
