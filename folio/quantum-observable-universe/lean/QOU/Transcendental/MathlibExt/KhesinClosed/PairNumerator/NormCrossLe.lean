import QOU.Transcendental.MathlibExt.KhesinClosed.ClosestLower

/-!
# The volume spanned by the difference of two curves and their velocities: `norm_cross_le`

One step towards `det_other`; see `PairNumerator.lean`.

Archimedean step: T2 norm_cross_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open QOU.FluidDynamics.KhesinHelicityR3
local infixl:74 " ⨯₃ " => crossProduct

lemma norm_cross_le (a b : E3) : ‖a ⨯₃ b‖ ≤ 2 * (‖a‖ * ‖b‖) := by
  have h : ∀ i j, |a i * b j| ≤ ‖a‖ * ‖b‖ := fun i j => by
    rw [abs_mul]
    exact mul_le_mul (norm_le_pi_norm a i) (norm_le_pi_norm b j) (abs_nonneg _) (norm_nonneg _)
  refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun i => ?_
  rw [Real.norm_eq_abs]
  fin_cases i <;> simp only [cross_apply, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] <;>
    refine (abs_sub _ _).trans ?_
  · linarith [h 1 2, h 2 1]
  · linarith [h 2 0, h 0 2]
  · linarith [h 0 1, h 1 0]

end MathlibExt.KhesinClosed
