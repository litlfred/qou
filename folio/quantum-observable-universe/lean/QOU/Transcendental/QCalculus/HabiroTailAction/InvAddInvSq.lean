import QOU.Transcendental.QCalculus.HabiroTailAction.PhiSq
import QOU.Transcendental.QCalculus.HabiroTailAction.Sqrt5Nonneg

/-!
# `HabiroTailAction`, step 5 of 12: `inv_add_inv_sq`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 inv_add_inv_sq
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-- `ψ + ψ² = 1` where `ψ = φ⁻¹` (from `φ² = φ + 1` divided by `φ²`). -/
lemma inv_add_inv_sq : phi⁻¹ + (phi⁻¹) ^ 2 = 1 := by
  have hp := phi_ne
  have h := phi_sq
  field_simp
  nlinarith [h]

end QOU.QBeta.HabiroTailAction
