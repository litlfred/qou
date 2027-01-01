import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated

/-!
# Properties of the Biot–Savart integral on the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

/-- `z ↦ V(y z)`. -/
noncomputable abbrev tr (V : S3 → T3) (y : S3) (z : S3) : T3 := V (y * z)

/-- Its derivatives along the flows. -/
noncomputable abbrev tr' (V : S3 → T3) (y : S3) (a : Fin 3) (z : S3) : T3 := D V (y * z) (rot z⁻¹ (bas a))

end QOU.FluidDynamics.S3
