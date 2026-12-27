import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `sum_sq`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `sum_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma sum_sq {y : E4} (hy : ‖y‖ = 1) : y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 + y 3 ^ 2 = 1 := by
  have := EuclideanSpace.norm_sq_eq y
  rw [hy, Fin.sum_univ_four] at this
  simp only [Real.norm_eq_abs, sq_abs, one_pow] at this
  linarith

end QOU.FluidDynamics.S3
