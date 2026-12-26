import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoBandPeakErr

/-!
# `KashaevConstant`, step 13 of 37: `tendsto_bandCentre_sub_log`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_bandCentre_sub_log
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `c_N − log N → 0`. -/
theorem tendsto_bandCentre_sub_log :
    Tendsto (fun N : ℕ => bandCentre N - Real.log N) atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  have hs := tendsto_sin_saddleAngle
  have hc := tendsto_cos_saddleAngle
  have hlog : Tendsto (fun N : ℕ => Real.log (2 * Real.sin (saddleAngle N))) atTop (𝓝 0) := by
    have := ((Real.continuousAt_log (by norm_num : (2 * (1 / 2 : ℝ)) ≠ 0)).tendsto).comp
      (hs.const_mul 2)
    simpa [Function.comp_def] using this
  have hcot := ((tendsto_const_div_atTop_nhds_zero_nat (π / 6)).mul
    (hc.div hs (by norm_num)))
  rw [zero_mul] at hcot
  have h := hlog.add hcot
  rw [add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hsin : 0 < Real.sin (saddleAngle N) := by
    obtain ⟨h1, h2⟩ := argmax_angle_mem hN
    unfold saddleAngle
    exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  unfold bandCentre
  rw [show 2 * (N : ℝ) * Real.sin (saddleAngle N) = (N : ℝ) * (2 * Real.sin (saddleAngle N)) by ring,
    Real.log_mul hNR.ne' (by positivity)]
  simp only [Pi.div_apply]
  rw [div_mul_div_comm, mul_comm (6 : ℝ) N]
  ring

end QOU.Knot.FigureEightVolume
