import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.ContinuousRe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord.ReLt

/-!
# Real and imaginary part of a unit quaternion along the flows: `continuousOn_comp_re`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Coord`.

Archimedean step: T2 `continuousOn_comp_re`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma continuousOn_comp_re {f : ℝ → ℝ} (hf : ContinuousOn f (Iio 1)) : ContinuousOn (fun z => f (re z)) {1}ᶜ :=
  hf.comp continuous_re.continuousOn fun _ hz => re_lt hz

end S3

end QOU.FluidDynamics
