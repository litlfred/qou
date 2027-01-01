import QOU.Transcendental.MassTheory.Backing.MtowerProductForm.SummableNode

/-!
# `MtowerProductForm`, step 7 of 8: `tsum_coeff`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 tsum_coeff
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

theorem tsum_coeff (hx : ‖x‖ < ‖q‖) (hq : 1 < ‖q‖) : ∑' n, coeff q x n = (q - q⁻¹) * ∑' m, node q x m := by
  have h4 : ∑' m, ∑' n, term q x n m = ∑' n, ∑' m, term q x n m :=
    (summable_term hx hq).tsum_comm' (fun n => (hasSum_nodes x hq n).summable) fun m => (hasSum_log hx hq m).summable
  have h5 : ∑' m, node q x m = (q - q⁻¹)⁻¹ * ∑' n, coeff q x n := by
    rw [← tsum_mul_left]
    exact (tsum_congr fun m => (hasSum_log hx hq m).tsum_eq.symm).trans
      (h4.trans (tsum_congr fun n => (hasSum_nodes x hq n).tsum_eq))
  rw [h5, mul_inv_cancel_left₀ (sub_inv_ne_zero hq)]

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
