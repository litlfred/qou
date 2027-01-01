import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.ArgLarge
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff.Defs

/-!
# Cutoff functions at the identity of the 3-sphere: `cut_one`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff`.

Archimedean step: T2 `cut_one`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

lemma cut_one {z : S3} (hz : z ≠ 1) : ∀ᶠ n in atTop, cut n z = 1 :=
  (arg_large (sub_pos.2 (re_lt hz))).mono fun _ h => smoothTransition.one_of_one_le (h z le_rfl).le

end QOU.FluidDynamics.S3
