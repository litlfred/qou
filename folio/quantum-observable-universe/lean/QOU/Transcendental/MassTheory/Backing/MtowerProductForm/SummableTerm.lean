import QOU.Transcendental.MassTheory.Backing.MtowerProductForm

/-!
# `MtowerProductForm`, step 1 of 8: `summable_term`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 summable_term
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

theorem summable_term (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) :
    Summable fun p : ℕ × ℕ => term q x p.1 p.2 := by
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  have h2 : (0 : ℝ) ≤ ‖q‖⁻¹ := inv_nonneg.2 h0.le
  have h1 : ‖q‖⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have h3 : ‖x‖ * ‖q‖⁻¹ < 1 := by rw [← div_eq_mul_inv, div_lt_one h0]; exact hx
  have hs := (summable_geometric_of_lt_one (by positivity) h3).mul_of_nonneg
    (summable_geometric_of_lt_one (r := ‖q‖⁻¹ ^ 2) (by positivity) (pow_lt_one₀ h2 h1 two_ne_zero))
    (fun _ => by positivity) (fun _ => by positivity)
  exact Summable.of_norm_bounded hs fun p => norm_term_le x hq p.1 p.2

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
