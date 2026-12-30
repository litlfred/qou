import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.FlowZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.HasDerivAtRe

/-!
# Real and imaginary part of a unit quaternion along the flows: `hasDerivAt_comp_re`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `hasDerivAt_comp_re`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma hasDerivAt_comp_re {f : ℝ → ℝ} {f' : ℝ} (a : Fin 3) {z : S3} (h : HasDerivAt f f' (re z)) :
    HasDerivAt (fun s => f (re (flow a s * z))) (f' * -im z a) 0 :=
  HasDerivAt.comp (0 : ℝ) (by rwa [flow_zero]) (hasDerivAt_re a z)

end S3

end QOU.FluidDynamics
