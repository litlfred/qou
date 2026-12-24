import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoDenomDivM

/-!
# `DilogPartBWP1Refutation`, step 18 of 24: `tendsto_log_denom_div_m`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_log_denom_div_m
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `log(m+e^{−m})/m → 0`. -/
theorem tendsto_log_denom_div_m :
    Tendsto (fun m : ℕ => Real.log ((m : ℝ) + Real.exp (-(m : ℝ))) / (m : ℝ)) atTop (𝓝 0) := by
  have hcomp : Tendsto (fun m : ℕ =>
      Real.log ((m : ℝ) + Real.exp (-(m : ℝ))) / ((m : ℝ) + Real.exp (-(m : ℝ))))
      atTop (𝓝 0) := tendsto_log_div_self_atTop.comp wpRef_denom_atTop
  have hprod := hcomp.mul tendsto_denom_div_m
  rw [mul_one] at hprod
  refine hprod.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with m hm
  have hm0 : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
  have hd : (m : ℝ) + Real.exp (-(m : ℝ)) ≠ 0 := ne_of_gt (wpRef_denom_pos m)
  field_simp

end QOU.Archimedean
