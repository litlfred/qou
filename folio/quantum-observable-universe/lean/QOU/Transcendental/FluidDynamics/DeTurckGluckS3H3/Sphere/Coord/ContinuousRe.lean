import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs

/-!
# Real and imaginary part of a unit quaternion along the flows: `continuous_re`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `continuous_re`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma continuous_re : Continuous re := (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 4)).continuous.comp isEmbedding_v.continuous

end S3

end QOU.FluidDynamics
