import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# The integrated identities on the 3-sphere: `tendsto_im`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrated`.

Archimedean step: T3 `tendsto_im`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma tendsto_im : Tendsto im (𝓝[≠] 1) (𝓝 0) := by
  have := continuous_im.tendsto (1 : S3)
  rw [show im 1 = 0 by ext i; fin_cases i <;> simp [im, one_v]] at this
  exact this.mono_left nhdsWithin_le_nhds

end QOU.FluidDynamics.S3
