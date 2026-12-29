import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Defs

/-!
# The volume of a ball in the 3-sphere: `measurableSet_region`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `measurableSet_region`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma measurableSet_region (R : ℝ) : MeasurableSet {x : ℝ × ℝ | 0 < x.1 ^ 2 + x.2 ^ 2 ∧
    x.1 ^ 2 + x.2 ^ 2 < 1 ∧ cos R * √(x.1 ^ 2 + x.2 ^ 2) < x.1} := by
  have o1 : IsOpen {x : ℝ × ℝ | 0 < x.1 ^ 2 + x.2 ^ 2} := isOpen_lt (by fun_prop) (by fun_prop)
  have o2 : IsOpen {x : ℝ × ℝ | x.1 ^ 2 + x.2 ^ 2 < 1} := isOpen_lt (by fun_prop) (by fun_prop)
  have o3 : IsOpen {x : ℝ × ℝ | cos R * √(x.1 ^ 2 + x.2 ^ 2) < x.1} :=
    isOpen_lt (by fun_prop) (by fun_prop)
  exact (o1.inter (o2.inter o3)).measurableSet

end QOU.FluidDynamics.S3
