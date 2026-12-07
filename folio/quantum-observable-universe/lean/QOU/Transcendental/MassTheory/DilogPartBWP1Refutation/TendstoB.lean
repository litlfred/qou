import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.LogDeltaUpper

/-!
# `DilogPartBWP1Refutation`, step 22 of 24: `tendsto_B`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_B
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- **(B)** `log(1 − x·q_m^m)/m → −1`.  Squeeze `(log β_m − β_m)/m ≤ log δ_m/m ≤ log β_m/m`
    (from `logDelta_lower`/`logDelta_upper`, divided by `m>0`), both ends `→ −1`. -/
theorem tendsto_B (hx0 : 0 < x) (hx1 : x < 1) :
    Tendsto (fun m : ℕ => Real.log (1 - x * (qSeq x m) ^ m) / (m : ℝ)) atTop (𝓝 (-1)) := by
  have hupper := tendsto_log_wpRefBeta_div_m hx0 hx1
  have hlower : Tendsto (fun m : ℕ => (Real.log (wpRefBeta x m) - wpRefBeta x m) / (m : ℝ))
      atTop (𝓝 (-1)) := by
    have hbm : Tendsto (fun m : ℕ => wpRefBeta x m / (m : ℝ)) atTop (𝓝 0) := by
      have hinv : Tendsto (fun m : ℕ => ((m : ℝ))⁻¹) atTop (𝓝 0) :=
        tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop (R := ℝ))
      have := (tendsto_wpRefBeta_zero hx0).mul hinv
      rw [mul_zero] at this; simpa [div_eq_mul_inv] using this
    have hcomb := hupper.sub hbm
    rw [sub_zero] at hcomb
    refine hcomb.congr (fun m => ?_)
    rw [sub_div]
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlower hupper ?_ ?_
  · filter_upwards [eventually_gt_atTop 0] with m hm
    have hm' : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm
    exact (div_le_div_iff_of_pos_right hm').mpr (logDelta_lower hx0 hx1 m)
  · filter_upwards [eventually_gt_atTop 0] with m hm
    have hm' : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm
    exact (div_le_div_iff_of_pos_right hm').mpr (logDelta_upper hx0 hx1 m)

end QOU.Archimedean
