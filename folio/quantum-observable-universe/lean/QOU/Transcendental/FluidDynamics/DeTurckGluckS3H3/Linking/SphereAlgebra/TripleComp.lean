import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `triple_comp`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `triple_comp`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The triple product of imaginary parts. -/
lemma triple_comp (y a b d : E4) : triple (comp y a) (comp y b) (comp y d) = dot4 y y * -det4 d y a b := by
  simp [triple, comp, det4, dot4]; ring

end QOU.FluidDynamics.S3
