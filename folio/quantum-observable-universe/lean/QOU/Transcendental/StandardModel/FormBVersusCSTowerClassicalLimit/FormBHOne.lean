import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.CsTowerAtOne

/-!
# `FormBVersusCSTowerClassicalLimit`, step 3 of 13: `formBH_one`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 formBH_one
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- `H(1) = 1/(4π)`. -/
theorem formBH_one : formBH 1 = 1 / (4 * Real.pi) := by
  unfold formBH
  have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp
  norm_num

end
end QOU.AlphaEM.ClassicalLimit
