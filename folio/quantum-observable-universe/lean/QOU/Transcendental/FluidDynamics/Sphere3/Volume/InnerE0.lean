import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Split
import QOU.Transcendental.FluidDynamics.Sphere3.Volume.E0

/-!
# The volume of a ball in the 3-sphere: `inner_e0`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `inner_e0`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma inner_e0 (x : ℝ × EuclideanSpace ℝ (Fin 3)) : ⟪e0, split x⟫ = x.1 := by
  simp [e0, split, EuclideanSpace.inner_single_left]

end QOU.FluidDynamics.S3
