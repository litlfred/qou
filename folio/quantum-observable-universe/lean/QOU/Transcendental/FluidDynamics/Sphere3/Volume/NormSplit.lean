import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Split

/-!
# The volume of a ball in the 3-sphere: `norm_split`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `norm_split`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_split (x : ℝ × EuclideanSpace ℝ (Fin 3)) : ‖split x‖ = √(x.1 ^ 2 + ‖x.2‖ ^ 2) := by
  rw [EuclideanSpace.norm_eq, EuclideanSpace.norm_sq_eq, Fin.sum_univ_succ]
  simp [split]

end QOU.FluidDynamics.S3
