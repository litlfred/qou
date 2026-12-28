import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import MathlibExt.HyperbolicReflection.Triangle
import Mathlib.Topology.Compactness.Compact
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.WallToPoint

/-!
# Hyperbolic triangles in the upper half-plane

Archimedean step: T3 `cosh_eq`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber

/-- The hyperbolic cosine of the distance in the coordinates. -/
theorem cosh_eq (z z' : ℍ) :
    2 * Real.cosh (dist z z') = qa z * qc z' + qa z' * qc z - 2 * qb z * qb z' := by
  have := z.im_pos
  have := z'.im_pos
  rw [cosh_dist_eq]; simp only [qa, qb, qc]; field_simp

end MathlibExt.UpperHalfPlaneWall
