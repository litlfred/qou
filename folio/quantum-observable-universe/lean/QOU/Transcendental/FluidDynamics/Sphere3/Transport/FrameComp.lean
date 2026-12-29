import QOU.Transcendental.FluidDynamics.Sphere3.Transport.SumSq
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Inner4

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `frame_comp`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `frame_comp`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma frame_comp {y : E4} (hy : ‖y‖ = 1) (w : E4) : frame y (comp y w) = w - ⟪y, w⟫ • y := by
  have h := sum_sq hy
  rw [inner4]
  ext i
  fin_cases i <;> simp [comp, frame]
  · linear_combination w 0 * h
  · linear_combination w 1 * h
  · linear_combination w 2 * h
  · linear_combination w 3 * h

end QOU.FluidDynamics.S3
