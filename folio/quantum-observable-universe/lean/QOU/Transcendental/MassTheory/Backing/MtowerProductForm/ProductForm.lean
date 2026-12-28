import QOU.Transcendental.MassTheory.Backing.MtowerProductForm.TsumCoeff

/-!
# `MtowerProductForm`, step 8 of 8: `product_form`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 product_form
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

/-- **The product form.** Both series converge absolutely, and they agree up to the factor `h`. The term `n = 0` of
the first series is `0`. -/
theorem product_form (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) :
    (Summable fun n => ‖coeff q x n‖) ∧ (Summable fun m => ‖node q x m‖) ∧
      ∑' n, coeff q x n = (q - q⁻¹) * ∑' m, node q x m :=
  ⟨(summable_coeff hx hq).norm, (summable_node hx hq).norm, tsum_coeff hx hq⟩

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
