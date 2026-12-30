import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.AbsJ
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.IntegrableDotL

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `integrable_J`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `integrable_J`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma integrable_J : Integrable (dotL kJ) vol := integrable_dotL (C := π) continuousOn_kJ fun z h1 h => by
  rw [abs_J h1]
  have a := J_mul h1 h
  have b := norm_im_le z
  have c := norm_nonneg (im z)
  calc _ ≤ π * 1 := by gcongr; exact pow_le_one₀ c b
    _ = π := mul_one _

end S3

end QOU.FluidDynamics
