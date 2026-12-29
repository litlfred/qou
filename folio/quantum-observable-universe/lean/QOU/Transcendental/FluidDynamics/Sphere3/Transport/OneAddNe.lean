import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerEqNegOneIff

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `one_add_ne`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `one_add_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma one_add_ne {x y : S3} (h : y.v ≠ -x.v) : 1 + ⟪x.v, y.v⟫ ≠ 0 := fun h1 =>
  h ((inner_eq_neg_one_iff x y).1 (by linarith))

end QOU.FluidDynamics.S3
