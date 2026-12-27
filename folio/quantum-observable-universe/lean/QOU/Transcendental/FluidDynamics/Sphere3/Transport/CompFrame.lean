import QOU.Transcendental.FluidDynamics.Sphere3.Transport.SumSq

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `comp_frame`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `comp_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma comp_frame {y : E4} (hy : ‖y‖ = 1) (a : T3) : comp y (frame y a) = a := by
  have h := sum_sq hy
  ext i
  fin_cases i <;> simp [comp, frame]
  · linear_combination a 0 * h
  · linear_combination a 1 * h
  · linear_combination a 2 * h

end QOU.FluidDynamics.S3
