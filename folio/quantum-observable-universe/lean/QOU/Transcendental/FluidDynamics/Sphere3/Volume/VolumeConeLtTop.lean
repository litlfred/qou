import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Defs

/-!
# The volume of a ball in the 3-sphere: `volume_cone_lt_top`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `volume_cone_lt_top`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma volume_cone_lt_top (p : E4) (R : ℝ) : volume (cone p R) < ⊤ :=
  (measure_mono fun _ hx => mem_ball_zero_iff.2 hx.2.1).trans_lt
    (measure_ball_lt_top (x := (0 : E4)) (r := 1))

end QOU.FluidDynamics.S3
