import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoLogDenomDivM

/-!
# `DilogPartBWP1Refutation`, step 19 of 24: `tendsto_log_wpRefBeta_div_m`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_log_wpRefBeta_div_m
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `log β_m/m → −1`. -/
theorem tendsto_log_wpRefBeta_div_m (hx0 : 0 < x) (hx1 : x < 1) :
    Tendsto (fun m : ℕ => Real.log (wpRefBeta x m) / (m : ℝ)) atTop (𝓝 (-1)) := by
  have hLinv : Tendsto (fun m : ℕ => Real.log (wpRefL x) / (m : ℝ)) atTop (𝓝 0) := by
    have hinv : Tendsto (fun m : ℕ => ((m : ℝ))⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop (R := ℝ))
    have := hinv.const_mul (Real.log (wpRefL x))
    rw [mul_zero] at this; simpa [div_eq_mul_inv] using this
  have hcombo : Tendsto (fun m : ℕ =>
      Real.log (wpRefL x) / (m : ℝ) - 1 - Real.log ((m : ℝ) + Real.exp (-(m : ℝ))) / (m : ℝ))
      atTop (𝓝 (0 - 1 - 0)) :=
    (hLinv.sub tendsto_const_nhds).sub tendsto_log_denom_div_m
  rw [zero_sub, sub_zero] at hcombo
  refine hcombo.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with m hm
  have hm0 : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
  rw [log_wpRefBeta_eq hx0 hx1 m]
  field_simp

end QOU.Archimedean
