import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.DistanceDistribution
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities

/-!
# Integrability of the kernels on the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

instance : IsFiniteMeasure vol := ⟨by rw [vol_univ]; exact ENNReal.ofReal_lt_top⟩

/-- The point opposite to `1`. -/
noncomputable def opp : S3 := ⟨-(1 : S3).v, by rw [norm_neg, (1 : S3).norm_v]⟩

end QOU.FluidDynamics.S3
