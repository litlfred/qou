import QOU.Transcendental.MassTheory.Backing.MtowerProductForm.SummableCoeff

/-!
# `MtowerProductForm`, step 6 of 8: `summable_node`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 summable_node
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

theorem summable_node (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) : Summable (node q x) :=
  (summable_term hx hq).prod_symm.prod.congr fun m => (hasSum_log hx hq m).tsum_eq

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
