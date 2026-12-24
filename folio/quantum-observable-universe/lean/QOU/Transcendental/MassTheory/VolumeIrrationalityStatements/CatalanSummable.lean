import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.SummableInvSuccSq

/-!
# `VolumeIrrationalityStatements`, step 2 of 6: `catalan_summable`

Split from `QOU.Transcendental.MassTheory.VolumeIrrationalityStatements` so that each module carries one archimedean step
(issue #12834). The file's overview is in `VolumeIrrationalityStatements.lean`.

Archimedean step: T2 catalan_summable
-/

namespace QOU.Transcendental.Volumes
open Real

theorem catalan_summable :
    Summable (fun n : ℕ => (-1 : ℝ) ^ n / ((2 * (n : ℝ) + 1) ^ 2)) := by
  refine Summable.of_norm_bounded summable_inv_succ_sq (fun n => ?_)
  have hpos : (0 : ℝ) < ((n : ℝ) + 1) ^ 2 := by positivity
  have hle : ((n : ℝ) + 1) ^ 2 ≤ (2 * (n : ℝ) + 1) ^ 2 := by
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    nlinarith
  rw [norm_div, norm_pow, norm_neg, norm_one, one_pow, Real.norm_eq_abs,
    abs_of_pos (by positivity : (0 : ℝ) < (2 * (n : ℝ) + 1) ^ 2)]
  exact one_div_le_one_div_of_le hpos hle

end QOU.Transcendental.Volumes
