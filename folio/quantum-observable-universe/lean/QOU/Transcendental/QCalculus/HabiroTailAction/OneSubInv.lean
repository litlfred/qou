import QOU.Transcendental.QCalculus.HabiroTailAction.InvAddInvSq
import QOU.Transcendental.QCalculus.HabiroTailAction.Sqrt5Nonneg

/-!
# `HabiroTailAction`, step 6 of 12: `one_sub_inv`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 one_sub_inv
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-- `1 - ψ = ψ²`. -/
lemma one_sub_inv : 1 - phi⁻¹ = (phi⁻¹) ^ 2 := by
  have := inv_add_inv_sq; linarith

end QOU.QBeta.HabiroTailAction
