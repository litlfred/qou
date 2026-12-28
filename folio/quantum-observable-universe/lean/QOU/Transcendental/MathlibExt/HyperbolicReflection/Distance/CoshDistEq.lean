import MathlibExt.HyperbolicReflection.Wall

/-!
# Reflections in geodesics and the distance of the upper half-plane

Archimedean step: T3 `cosh_dist_eq`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane
open scoped MatrixGroups

/-- Hyperbolic cosine of the distance. -/
theorem cosh_dist_eq (z z' : ℍ) : Real.cosh (dist z z') =
    (z.re ^ 2 + z.im ^ 2 + (z'.re ^ 2 + z'.im ^ 2) - 2 * z.re * z'.re) / (2 * z.im * z'.im) := by
  rw [cosh_dist, Complex.dist_eq, Complex.sq_norm, Complex.normSq_apply]
  have := z.im_pos
  have := z'.im_pos
  field_simp
  simp
  ring

end MathlibExt.UpperHalfPlaneWall
