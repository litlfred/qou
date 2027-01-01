import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.AbsQMul
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.IntegrableDotL

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `integrable_Q`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `integrable_Q`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma integrable_Q : Integrable (dotL kQ) vol := integrable_dotL continuousOn_kQ fun _ => abs_Q_mul

end S3

end QOU.FluidDynamics
