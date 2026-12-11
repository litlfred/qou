import QOU.Transcendental.QCalculus.HabiroTailAction.OneSubInv
import QOU.Transcendental.QCalculus.HabiroTailAction.Sqrt5Nonneg

/-!
# `HabiroTailAction`, step 7 of 12: `one_add_inv`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 one_add_inv
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-- `1 + ψ = φ`. -/
lemma one_add_inv : 1 + phi⁻¹ = phi := by
  have hp := phi_ne
  have h := phi_sq
  field_simp
  nlinarith [h]

end QOU.QBeta.HabiroTailAction
