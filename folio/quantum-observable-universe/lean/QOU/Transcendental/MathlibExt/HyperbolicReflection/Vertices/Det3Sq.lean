import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.ExistsJoinedIn
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.PairCross

/-!
# The sides of a hyperbolic triangle with given angles

Archimedean step: T3 `det3_sq`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- The determinant of three points, in terms of their distances. -/
theorem det3_sq (x y z : ℍ) : det3 x y z ^ 2 = 4 * (Real.sinh (dist y z) ^ 2 *
    Real.sinh (dist z x) ^ 2 -
      (Real.cosh (dist y z) * Real.cosh (dist z x) - Real.cosh (dist x y)) ^ 2) := by
  rw [← pair_cross_self, ← pair_cross_self, show Real.cosh (dist y z) * Real.cosh (dist z x) -
    Real.cosh (dist x y) = -(cross y z).pair (cross z x) by rw [pair_cross]; ring]
  simp only [cross, Form.pair, det3]
  linear_combination -((qb y * qc z - qc y * qb z) * qa x - (qa y * qc z - qc y * qa z) * qb x +
    (qa y * qb z - qb y * qa z) * qc x) ^ 2 * disc_eq z

end MathlibExt.UpperHalfPlaneWall
