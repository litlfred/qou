import MathlibExt.DiagonalOperator.SelfAdjoint

/-!
# Entrywise bounds in `ℓ²`

`norm_le_of_entries`: if `‖w i‖ ≤ C ‖v i‖` for all `i`, then `‖w‖ ≤ C ‖v‖`.

Archimedean step: T2 norm_le_of_entries
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator

variable {ι : Type*}

/-- An entrywise bound is a bound in `ℓ²`. -/
theorem norm_le_of_entries {C : ℝ} (hC : 0 ≤ C) {w v : L2 ι} (h : ∀ i, ‖w i‖ ≤ C * ‖v i‖) : ‖w‖ ≤ C * ‖v‖ := by
  have two_pos' : (0 : ℝ) < (2 : ENNReal).toReal := by norm_num
  have e : ‖((C : ℂ) • v : L2 ι)‖ = C * ‖v‖ := by rw [norm_smul, Complex.norm_real, Real.norm_of_nonneg hC]
  rw [← e]
  refine lp.norm_le_of_forall_sum_le two_pos' (norm_nonneg _) fun s => ?_
  refine le_trans (Finset.sum_le_sum fun i _ => ?_) (lp.sum_rpow_le_norm_rpow two_pos' _ s)
  refine Real.rpow_le_rpow (norm_nonneg _) ?_ two_pos'.le
  rw [lp.coeFn_smul, Pi.smul_apply, norm_smul, Complex.norm_real, Real.norm_of_nonneg hC]
  exact h i

end MathlibExt.DiagonalOperator
