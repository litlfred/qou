import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.DetGclEq

/-!
# `FormBVersusCSTowerClassicalLimit`, step 11 of 13: `detGcl_ne_zero`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 detGcl_ne_zero
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

theorem detGcl_ne_zero : detGcl ≠ 0 := by
  rw [detGcl_eq]; have := Real.pi_pos; positivity

end
end QOU.AlphaEM.ClassicalLimit
