import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.DistPosLt

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `quadInt₂_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `quadInt₂_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Generic

variable {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v)

include h h'

lemma quadInt₂_eq : quadInt₂ (dot4 x.v y.v) = (sin (dist x y) + (π - dist x y) * cos (dist x y)) / (2 * sin (dist x y) ^ 3) := by
  obtain ⟨h1, h2⟩ := dist_pos_lt h h'
  rw [← integral_quad_sq h1 h2, cos_dist, ← dot4_eq]; rfl

end Generic

end QOU.FluidDynamics.S3
