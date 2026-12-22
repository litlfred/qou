import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.FormBHOne

/-!
# `FormBVersusCSTowerClassicalLimit`, step 4 of 13: `isFormB_one_iff`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 isFormB_one_iff
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- At `q = 1` the Form-B relation no longer depends on `c`. -/
theorem isFormB_one_iff (T c α : ℝ) :
    IsFormB T c 1 α ↔ 1 / α = T + zeroMode + α / (4 * Real.pi) := by
  unfold IsFormB
  rw [hecke_one, formBH_one]
  constructor <;> intro h <;> (rw [h]; ring)

end
end QOU.AlphaEM.ClassicalLimit
