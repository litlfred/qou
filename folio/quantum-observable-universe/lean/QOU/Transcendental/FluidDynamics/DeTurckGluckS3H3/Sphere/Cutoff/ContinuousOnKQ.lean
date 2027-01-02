import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousOnKJ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ContinuousOnKP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs

/-!
# Cutoff functions at the identity of the 3-sphere: `continuousOn_kQ`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `continuousOn_kQ`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma continuousOn_kQ : ContinuousOn (fun z => kQ (re z)) {1}ᶜ :=
  (continuous_re.continuousOn.mul continuousOn_kP).add continuousOn_kJ

end QOU.FluidDynamics.S3
