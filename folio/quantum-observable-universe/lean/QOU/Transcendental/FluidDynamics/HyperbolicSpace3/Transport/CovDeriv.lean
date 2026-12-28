import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: definitions

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

/-- The covariant derivative, in the frame, of a field with value `w` and derivative `w'` along a
curve of frame velocity `u`. -/
noncomputable def covDeriv (u w w' : T3) : T3 := w' + ⟪u, w⟫ • e - ⟪e, w⟫ • u

end QOU.FluidDynamics.H3
