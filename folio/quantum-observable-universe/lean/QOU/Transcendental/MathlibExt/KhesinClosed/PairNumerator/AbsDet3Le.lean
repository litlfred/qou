import QOU.Transcendental.MathlibExt.KhesinClosed.PairNumerator.NormCrossLe

/-!
# The volume spanned by the difference of two curves and their velocities: `abs_det3_le`

One step towards `det_other`; see `PairNumerator.lean`.

Archimedean step: T2 abs_det3_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open QOU.FluidDynamics.KhesinHelicityR3
local infixl:74 " ⨯₃ " => crossProduct

lemma abs_det3_le (a b c : E3) : |det3 a b c| ≤ 3 * (‖a ⨯₃ b‖ * ‖c‖) := by
  have h : ∀ i, |(a ⨯₃ b) i * c i| ≤ ‖a ⨯₃ b‖ * ‖c‖ := fun i => by
    rw [abs_mul]
    exact mul_le_mul (norm_le_pi_norm (a ⨯₃ b) i) (norm_le_pi_norm c i) (abs_nonneg _)
      (norm_nonneg _)
  have e : det3 a b c = (a ⨯₃ b) 0 * c 0 + (a ⨯₃ b) 1 * c 1 + (a ⨯₃ b) 2 * c 2 := by
    simp [det3_expand, cross_apply]; ring
  rw [e]
  refine (abs_add_three _ _ _).trans ?_
  linarith [h 0, h 1, h 2]

end MathlibExt.KhesinClosed
