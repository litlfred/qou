import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.ContDot
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `continuous_rot'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `continuous_rot'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

lemma continuous_rot' {U W : S3 → T3} (hU : Continuous U) (hW : Continuous W) (a : Fin 3) : Continuous fun z => rot' a z (U z) (W z) := by
  have c1 := continuous_re
  have c2 := continuous_im
  have c3 := continuous_im_apply a
  have c4 := continuous_crossC c2 hU
  have c5 := (continuous_crossC (continuous_im' a) hU).add (continuous_crossC c2 hW)
  have c7 := (cont_dot (continuous_im' a) hU).add (cont_dot c2 hW)
  have c8 : Continuous fun z => 2 * re z ^ 2 - 1 := (continuous_const.mul (c1.pow 2)).sub continuous_const
  have c9 : Continuous fun z => -(4 * re z * im z a) := ((continuous_const.mul c1).mul c3).neg
  exact ((((c9.smul hU).add (c8.smul hW)).add ((continuous_const.mul c3.neg).smul c4)).add ((continuous_const.mul c1).smul c5)).add
    ((continuous_const.mul c7).smul c2) |>.add ((continuous_const.mul (cont_dot c2 hU)).smul (continuous_im' a))

end QOU.FluidDynamics.S3
