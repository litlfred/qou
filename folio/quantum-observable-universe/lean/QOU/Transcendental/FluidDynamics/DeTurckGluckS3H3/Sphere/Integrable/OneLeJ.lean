import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.OneLeKJ

/-!
# Integrability of the kernels on the 3-sphere: `one_le_J`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `one_le_J`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

lemma one_le_J : 1 ≤ kJ (re z) := one_le_kJ (neg_one_le_re z) (re_lt hz)

end QOU.FluidDynamics.S3
