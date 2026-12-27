import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerEqNegOneIff

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `sin_dist_pos`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `sin_dist_pos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma sin_dist_pos {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v) : 0 < sin (dist x y) := by
  refine sin_pos_of_pos_of_lt_pi (dist_pos.2 h) (lt_of_le_of_ne (dist_le_pi x y) fun h1 => h' ?_)
  rw [← inner_eq_neg_one_iff, ← cos_dist, h1, cos_pi]

end QOU.FluidDynamics.S3
