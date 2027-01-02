import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.HasDerivAtFlow

/-!
# Real and imaginary part of a unit quaternion along the flows: `hasDerivAt_re`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `hasDerivAt_re`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma hasDerivAt_re (a : Fin 3) (z : S3) : HasDerivAt (fun s => re (flow a s * z)) (-im z a) 0 := by
  refine (hasDerivAt_coord' (hasDerivAt_flow a z) 0).congr_deriv ?_
  fin_cases a <;> simp [qm, bas, im]

end S3

end QOU.FluidDynamics
