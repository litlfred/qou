import MathlibExt.DiagonalOperator.SelfAdjoint

/-!
# Membership in `ℓ²` from an entrywise bound

`memℓp_of_entries`: if `‖f i‖ ≤ C ‖v i‖` for all `i` with `v ∈ ℓ²`, then `f ∈ ℓ²`.

Archimedean step: T2 memℓp_of_entries
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator

variable {ι : Type*}

/-- A sequence bounded entrywise by a multiple of an `ℓ²` sequence is in `ℓ²`. -/
theorem memℓp_of_entries {C : ℝ} (hC : 0 ≤ C) {f : ι → ℂ} {v : L2 ι} (h : ∀ i, ‖f i‖ ≤ C * ‖v i‖) : Memℓp f 2 := by
  have two_pos' : (0 : ℝ) < (2 : ENNReal).toReal := by norm_num
  refine memℓp_gen (Summable.of_nonneg_of_le (fun i => Real.rpow_nonneg (norm_nonneg _) _) (fun i => ?_)
    ((lp.memℓp ((C : ℂ) • v : L2 ι)).summable two_pos'))
  refine Real.rpow_le_rpow (norm_nonneg _) ?_ two_pos'.le
  rw [lp.coeFn_smul, Pi.smul_apply, norm_smul, Complex.norm_real, Real.norm_of_nonneg hC]
  exact h i

end MathlibExt.DiagonalOperator
