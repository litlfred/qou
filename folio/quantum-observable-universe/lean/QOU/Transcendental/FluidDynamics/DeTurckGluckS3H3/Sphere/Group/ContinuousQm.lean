import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure

/-!
# The 3-sphere as the group of unit quaternions: `continuous_qm`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

Archimedean step: T2 `continuous_qm`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

lemma continuous_qm : Continuous fun p : E4 × E4 => qm p.1 p.2 :=
  (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

end QOU.FluidDynamics.S3
