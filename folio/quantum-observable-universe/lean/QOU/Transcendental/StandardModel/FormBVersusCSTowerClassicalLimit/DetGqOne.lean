import QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit.DetGclNeZero

/-!
# `FormBVersusCSTowerClassicalLimit`, step 12 of 13: `detGq_one`

Split from `QOU.Transcendental.StandardModel.FormBVersusCSTowerClassicalLimit` so that each module carries one archimedean step.
The file's overview is in `FormBVersusCSTowerClassicalLimit.lean`. Statement and proof unchanged.

Archimedean step: T3 detGq_one
-/

namespace QOU.AlphaEM.ClassicalLimit
open Filter Topology
noncomputable section

/-- **`G_q(1) = G_cl`**: the `q`-deformed Gram determinant equals the classical one. -/
theorem detGq_one : detGq 1 = detGcl := by
  simp only [detGq, qN_one, gramDiag, detGcl]
  push_cast
  ring

end
end QOU.AlphaEM.ClassicalLimit
