import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra.Defs

/-!
# The integrands of the linking integrals on the 3-sphere in coordinates of `ℝ⁴`: `gradDist_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.SphereAlgebra`.

Archimedean step: T3 `gradDist_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

section Generic

variable {x y : S3} (h : x ≠ y) (h' : y.v ≠ -x.v)

include h h'

omit h in
lemma gradDist_eq : gradDist x y = (sin (dist x y))⁻¹ • -comp y.v x.v := by
  rw [gradDist, if_neg fun e => h' ((inner_eq_neg_one_iff _ _).1 e), map_neg]

end Generic

end QOU.FluidDynamics.S3
