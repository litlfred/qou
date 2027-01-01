import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Defs

/-!
# The stereographic images of closed curves in the 3-sphere: `v_ne`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `v_ne`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

lemma v_ne {x y : S3} (h : x ≠ y) : x.v ≠ y.v := fun e => h (S3.ext e)

end QOU.FluidDynamics.S3
