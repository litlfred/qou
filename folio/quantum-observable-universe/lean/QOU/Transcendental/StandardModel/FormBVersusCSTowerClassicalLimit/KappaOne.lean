import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.DetGqOne

/-!
# `FormBVersusCSTowerClassicalLimit`, step 13 of 13: `kappa_one`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 kappa_one
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- **`κ(1) = 1`.** -/
theorem kappa_one : detGcl / detGq 1 = 1 := by
  rw [detGq_one]; exact div_self detGcl_ne_zero

end
end QOU.AlphaEM.ClassicalLimit
