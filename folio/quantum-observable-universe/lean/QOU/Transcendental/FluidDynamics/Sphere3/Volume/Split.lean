import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Defs

/-!
# The volume of a ball in the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- `ℝ × ℝ³ → ℝ⁴`. -/
noncomputable def split : ℝ × EuclideanSpace ℝ (Fin 3) → E4 :=
  fun x => WithLp.toLp 2 (Fin.cons x.1 (WithLp.ofLp x.2))

end QOU.FluidDynamics.S3
