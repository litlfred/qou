import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormE
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Transport

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `transport_apply`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `transport_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

lemma transport_apply (y x : H3) (v : T3) :
    transport y x v = (2 * ⟪axis x y, flip v⟫ / ‖axis x y‖ ^ 2) • axis x y - flip v := by
  have h1 : Submodule.reflection (Submodule.span ℝ {e}) v = flip v := by
    rw [Submodule.reflection_singleton_apply, norm_e, flip]
    simp [two_mul, two_smul, add_smul]
  rw [transport, LinearIsometryEquiv.trans_apply, h1, Submodule.reflection_singleton_apply,
    ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, mul_div_assoc]
  norm_num

end QOU.FluidDynamics.H3
