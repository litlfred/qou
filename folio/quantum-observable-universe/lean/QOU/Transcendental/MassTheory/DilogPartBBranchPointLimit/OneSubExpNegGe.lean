import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.Wp1TendstoOfPowerBound

/-!
# `DilogPartBBranchPointLimit`, step 10 of 14: `one_sub_exp_neg_ge`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T3 one_sub_exp_neg_ge
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- `t·e⁻¹ ≤ 1 − e^{−t}` for `t ∈ [0,1]` (the branch-point gap lower bound). -/
theorem one_sub_exp_neg_ge {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    t * Real.exp (-1) ≤ 1 - Real.exp (-t) := by
  have hpos : 0 < Real.exp (-t) := Real.exp_pos _
  have h1 : (1 : ℝ) + t ≤ Real.exp t := by linarith [Real.add_one_le_exp t]
  have h2 : (1 + t) * Real.exp (-t) ≤ 1 := by
    have := mul_le_mul_of_nonneg_right h1 hpos.le
    rwa [← Real.exp_add, add_neg_cancel, Real.exp_zero] at this
  have hmono : Real.exp (-1) ≤ Real.exp (-t) := Real.exp_le_exp.mpr (by linarith)
  calc t * Real.exp (-1) ≤ t * Real.exp (-t) := mul_le_mul_of_nonneg_left hmono ht0
    _ ≤ 1 - Real.exp (-t) := by nlinarith [h2]

end QOU.Archimedean
