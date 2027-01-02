import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.ExistsJoinedIn

/-!
# The sides of a hyperbolic triangle with given angles

Archimedean step: T3 `pair_cross_self`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- The square of the geodesic through two points is the square of the hyperbolic sine of their
distance. -/
theorem pair_cross_self (z z' : ℍ) :
    (cross z z').pair (cross z z') = Real.sinh (dist z z') ^ 2 := by
  have h1 := Real.cosh_sq (dist z z')
  have h2 := cosh_eq z z'
  have h3 : Real.sinh (dist z z') ^ 2 = (qa z * qc z' + qa z' * qc z - 2 * qb z * qb z') ^ 2 / 4 -
      1 := by rw [← h2]; linarith
  rw [h3]
  simp only [cross, Form.pair]
  linear_combination -(qa z' * qc z' - qb z' ^ 2) * disc_eq z - disc_eq z'

end MathlibExt.UpperHalfPlaneWall
