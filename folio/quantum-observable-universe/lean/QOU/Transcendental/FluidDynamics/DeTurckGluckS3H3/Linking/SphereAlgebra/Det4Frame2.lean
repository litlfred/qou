import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `det4_frame₂`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `det4_frame₂`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The determinant of two points and two velocities. -/
lemma det4_frame₂ (x y : E4) (u v : T3) :
    det4 x y (frame x u) (frame y v) = -(dot4 x y * triple u v (comp y x)) + dot4 (frame x u) y * dot4 x (frame y v) +
      (dot4 x x * dot4 y y - dot4 x y ^ 2) * inner ℝ u v := by
  rw [inner3]; simp [det4, dot4, frame, triple, comp]; ring

end QOU.FluidDynamics.S3
