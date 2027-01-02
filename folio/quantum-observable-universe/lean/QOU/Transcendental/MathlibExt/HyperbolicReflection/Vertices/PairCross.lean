import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.ExistsJoinedIn
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Vertices.PairCrossSelf

/-!
# The sides of a hyperbolic triangle with given angles

Archimedean step: T3 `pair_cross`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- The product of two sides of a triangle, in terms of the lengths of its sides. -/
theorem pair_cross (x y z : ℍ) : (cross y z).pair (cross z x) =
    Real.cosh (dist x y) - Real.cosh (dist y z) * Real.cosh (dist z x) := by
  have h1 := cosh_eq x y
  have h2 := cosh_eq y z
  have h3 := cosh_eq z x
  have e1 : Real.cosh (dist x y) = (qa x * qc y + qa y * qc x - 2 * qb x * qb y) / 2 := by linarith
  have e2 : Real.cosh (dist y z) = (qa y * qc z + qa z * qc y - 2 * qb y * qb z) / 2 := by linarith
  have e3 : Real.cosh (dist z x) = (qa z * qc x + qa x * qc z - 2 * qb z * qb x) / 2 := by linarith
  rw [e1, e2, e3]
  simp only [cross, Form.pair]
  linear_combination ((qa x * qc y + qa y * qc x - 2 * qb x * qb y) / 2) * disc_eq z

end MathlibExt.UpperHalfPlaneWall
