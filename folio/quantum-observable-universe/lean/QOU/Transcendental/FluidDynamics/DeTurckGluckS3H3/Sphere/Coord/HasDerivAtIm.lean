import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.HasDerivAtFlow

/-!
# Real and imaginary part of a unit quaternion along the flows: `hasDerivAt_im`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `hasDerivAt_im`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma hasDerivAt_im (a : Fin 3) (z : S3) : HasDerivAt (fun s => im (flow a s * z)) (im' a z) 0 := by
  have h := hasDerivAt_coord' (hasDerivAt_flow a z)
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine (h 1).congr_deriv ?_
    fin_cases a <;> simp [qm, bas, im, im', re, cross_eq]
  · refine (h 2).congr_deriv ?_
    fin_cases a <;> simp [qm, bas, im, im', re, cross_eq]
  · refine (h 3).congr_deriv ?_
    fin_cases a <;> simp [qm, bas, im, im', re, cross_eq]

end S3

end QOU.FluidDynamics
