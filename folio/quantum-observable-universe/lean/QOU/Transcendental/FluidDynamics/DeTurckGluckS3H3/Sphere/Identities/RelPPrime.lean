import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `rel_p'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `rel_p'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

lemma rel_p' : kP' (re z) * (1 - re z ^ 2) = 3 * re z * kP (re z) + kJ (re z) := kP'_rel (neg_one_le_re z) (re_lt hz)

end QOU.FluidDynamics.S3
