import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `dot4_frame`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `dot4_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The inner product of two velocities. -/
lemma dot4_frame (x y : E4) (u v : T3) :
    dot4 (frame x u) (frame y v) = dot4 x y * inner ℝ u v + triple u v (comp y x) := by
  rw [inner3]; simp [dot4, frame, triple, comp]; ring

end QOU.FluidDynamics.S3
