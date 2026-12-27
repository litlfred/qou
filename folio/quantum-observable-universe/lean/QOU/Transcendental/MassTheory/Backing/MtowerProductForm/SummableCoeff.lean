import QOU.Transcendental.MassTheory.Backing.MtowerProductForm.SubInvNeZero

/-!
# `MtowerProductForm`, step 5 of 8: `summable_coeff`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 summable_coeff
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

theorem summable_coeff (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) : Summable (coeff q x) := by
  have h1 : Summable fun n => (q - q⁻¹)⁻¹ * coeff q x n :=
    (summable_term hx hq).prod.congr fun n => (hasSum_nodes x hq n).tsum_eq
  exact (summable_mul_left_iff (inv_ne_zero (sub_inv_ne_zero hq))).1 h1

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
