import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.FormBNeCsTowerAtOne

/-!
# `FormBVersusCSTowerClassicalLimit`, step 8 of 13: `formA_iff_formB_at_one`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 formA_iff_formB_at_one
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- **Form A and Form B coincide at `q = 1`.**  The Schwinger coefficient is the
    only thing separating them, and it multiplies `h² = 0` there.  So A and B are
    one construction; the CS tower is another. -/
theorem formA_iff_formB_at_one (T c α : ℝ) :
    IsFormB T 0 1 α ↔ IsFormB T c 1 α := by
  rw [isFormB_one_iff, isFormB_one_iff]

end
end QOU.AlphaEM.ClassicalLimit
