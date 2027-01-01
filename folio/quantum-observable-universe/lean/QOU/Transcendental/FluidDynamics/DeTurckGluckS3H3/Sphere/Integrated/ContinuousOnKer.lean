import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `continuousOn_ker`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `continuousOn_ker`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

section fields

variable {U W : S3 → T3} (hU : Continuous U) (hW : Continuous W)

include hU

lemma continuousOn_ker (e : ℝ) : ContinuousOn (fun z => ker e z (U z)) {1}ᶜ := by
  have h1 := continuous_crossC continuous_im hU
  exact continuousOn_kP.smul ((continuous_re.smul h1).add ((continuous_crossC continuous_im h1).const_smul e)).continuousOn

end fields

end QOU.FluidDynamics.S3
