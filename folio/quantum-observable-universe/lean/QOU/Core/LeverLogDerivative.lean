/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The lever derivative decomposition: the algebra

Algebraic half of `QOU.Transcendental.Nuclear.LeverLogDerivative` (per-theorem transcendental
strangler). Over any commutative ring, with `1/x` read as `Ring.inverse x` and `x ≠ 0` as
`IsUnit x`. The derivative values `f′`, `u′` enter as ring elements; the quotient rule itself is
the transcendental half's one step.
-/

noncomputable section

namespace QOU.QBeta.LeverLogDerivative

variable {α R : Type*} [CommRing R]

/-- The decomposition rewritten in gate form: the *un-levered* derivative of
the ratio recovers `f′` up to the log-derivative correction —
`u³·(f′/u³ − 3(u′/u)(f/u³)) = f′ − 3(u′/u)·f`. -/
theorem cube_lever_gate_form {f u : α → R} (f' u' : R) (q : α) (hu0 : IsUnit (u q)) :
    u q ^ 3 * (f' * Ring.inverse (u q ^ 3)
        - 3 * (u' * Ring.inverse (u q)) * (f q * Ring.inverse (u q ^ 3)))
      = f' - 3 * (u' * Ring.inverse (u q)) * f q := by
  have e := Ring.mul_inverse_cancel _ (hu0.pow 3)
  linear_combination (f' - 3 * (u' * Ring.inverse (u q)) * f q) * e

/-- **Static derivative recovery from the cube-lever slope (`thb7`).**
Adding the logarithmic-derivative correction `3·(u′/u)·f` to the rescaled cube-lever slope
recovers the bare numerator derivative `f′` whenever `u q` is a unit. -/
theorem cube_lever_static_recovery {f u : α → R} (f' u' : R) (q : α) (hu0 : IsUnit (u q)) :
    u q ^ 3 * (f' * Ring.inverse (u q ^ 3)
        - 3 * (u' * Ring.inverse (u q)) * (f q * Ring.inverse (u q ^ 3)))
      + 3 * (u' * Ring.inverse (u q)) * f q = f' := by
  rw [cube_lever_gate_form f' u' q hu0, sub_add_cancel]

end QOU.QBeta.LeverLogDerivative

end
