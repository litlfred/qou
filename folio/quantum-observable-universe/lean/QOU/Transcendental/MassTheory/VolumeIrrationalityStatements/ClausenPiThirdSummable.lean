import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.CatalanSummable

/-!
# `VolumeIrrationalityStatements`, step 3 of 6: `clausenPiThird_summable`

Split from `QOU.Transcendental.MassTheory.VolumeIrrationalityStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `VolumeIrrationalityStatements.lean`.

Archimedean step: T2 clausenPiThird_summable
-/

namespace QOU.Transcendental.Volumes
open Real

theorem clausenPiThird_summable :
    Summable (fun k : ℕ => Real.sin (((k : ℝ) + 1) * π / 3) / (((k : ℝ) + 1) ^ 2)) := by
  refine Summable.of_norm_bounded summable_inv_succ_sq (fun k => ?_)
  have hpos : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [norm_div, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hpos]
  exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) hpos.le

end QOU.Transcendental.Volumes
