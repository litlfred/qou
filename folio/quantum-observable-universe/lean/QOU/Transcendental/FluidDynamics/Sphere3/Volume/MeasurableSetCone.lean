import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Defs

/-!
# The volume of a ball in the 3-sphere: `measurableSet_cone`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `measurableSet_cone`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma measurableSet_cone (p : E4) (R : ℝ) : MeasurableSet (cone p R) := by
  have o1 : IsOpen {x : E4 | 0 < ‖x‖} := isOpen_lt (by fun_prop) (by fun_prop)
  have o2 : IsOpen {x : E4 | ‖x‖ < 1} := isOpen_lt (by fun_prop) (by fun_prop)
  have o3 : IsOpen {x : E4 | cos R * ‖x‖ < ⟪p, x⟫} := isOpen_lt (by fun_prop) (by fun_prop)
  exact (o1.inter (o2.inter o3)).measurableSet

end QOU.FluidDynamics.S3
