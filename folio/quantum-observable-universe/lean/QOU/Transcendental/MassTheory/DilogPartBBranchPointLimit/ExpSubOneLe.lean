import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.OneSubExpNegGe

/-!
# `DilogPartBBranchPointLimit`, step 11 of 14: `exp_sub_one_le`

Split from `QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBBranchPointLimit.lean`.

Archimedean step: T3 exp_sub_one_le
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- `e^s − 1 ≤ s·e` for `s ∈ [0,1]` (the cell-width upper bound). -/
theorem exp_sub_one_le {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    Real.exp s - 1 ≤ s * Real.exp 1 := by
  have hpos : 0 < Real.exp s := Real.exp_pos _
  have h1 : (1 : ℝ) - s ≤ Real.exp (-s) := by linarith [Real.add_one_le_exp (-s)]
  have h2 : (1 - s) * Real.exp s ≤ 1 := by
    have := mul_le_mul_of_nonneg_right h1 hpos.le
    rwa [← Real.exp_add, neg_add_cancel, Real.exp_zero] at this
  have hmono : Real.exp s ≤ Real.exp 1 := Real.exp_le_exp.mpr hs1
  calc Real.exp s - 1 ≤ s * Real.exp s := by nlinarith [h2]
    _ ≤ s * Real.exp 1 := mul_le_mul_of_nonneg_left hmono hs0

end QOU.Archimedean
