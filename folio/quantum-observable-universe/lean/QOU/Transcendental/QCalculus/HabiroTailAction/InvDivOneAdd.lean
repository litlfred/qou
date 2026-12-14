import QOU.Transcendental.QCalculus.HabiroTailAction.OneAddInv
import QOU.Transcendental.QCalculus.HabiroTailAction.Sqrt5Nonneg

/-!
# `HabiroTailAction`, step 8 of 12: `inv_div_one_add`

Split from `QOU.Transcendental.QCalculus.HabiroTailAction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HabiroTailAction.lean`.

Archimedean step: T1 inv_div_one_add
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-- `ψ/(1+ψ) = ψ²`. -/
lemma inv_div_one_add : phi⁻¹ / (1 + phi⁻¹) = (phi⁻¹) ^ 2 := by
  rw [one_add_inv]
  field_simp

end QOU.QBeta.HabiroTailAction
