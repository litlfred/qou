import QOU.Transcendental.MassTheory.Backing.MtowerProductForm.HasSumLog

/-!
# `MtowerProductForm`, step 4 of 8: `sub_inv_ne_zero`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 sub_inv_ne_zero
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

theorem sub_inv_ne_zero (hq : 1 < ‖q‖) : q - q⁻¹ ≠ 0 := fun h => by
  have h4 : ‖q‖ = ‖q‖⁻¹ := by rw [← norm_inv, ← sub_eq_zero.1 h]
  have h5 : ‖q‖⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
