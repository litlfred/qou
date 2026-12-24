import QOU.Transcendental.QCalculus.HabiroTailAction.InvDivOneAdd

/-!
# `HabiroTailAction`, step 9 of 12: `log_inv_phi`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 log_inv_phi
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-- `log ψ = - log φ`. -/
lemma log_inv_phi : Real.log (phi⁻¹) = - Real.log phi := by
  rw [Real.log_inv]

end QOU.QBeta.HabiroTailAction
