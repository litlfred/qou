import QOU.Transcendental.MassTheory.HyperbolicDihedralAngle.InnerEdgePerpNormal

/-!
# `HyperbolicDihedralAngle`, step 7 of 8: `dihedralAngle_eq_euclidean`

Split from `QOU.Transcendental.MassTheory.HyperbolicDihedralAngle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicDihedralAngle.lean`.

Archimedean step: T3 dihedralAngle_eq_euclidean
-/

namespace QOU.Archimedean

open RealInnerProductSpace

/-- **The hyperbolic dihedral angle** along a common edge, between two
edge-perpendicular in-face tangent vectors `e₁, e₂` at height `z`: the hyperbolic
angle between them.  (For a vertical edge these are horizontal vectors; File 1
makes the value height-independent and equal to the Euclidean angle.) -/
noncomputable def dihedralAngle (z : ℝ) (e₁ e₂ : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  hypAngle z e₁ e₂

/-- The hyperbolic dihedral angle equals the Euclidean angle between the two
edge-perpendicular in-face tangent vectors (File 1, `z > 0`) — hence is
height-independent. -/
theorem dihedralAngle_eq_euclidean {z : ℝ} (hz : 0 < z)
    (e₁ e₂ : EuclideanSpace ℝ (Fin 2)) :
    dihedralAngle z e₁ e₂ = InnerProductGeometry.angle e₁ e₂ :=
  hypAngle_eq_angle hz e₁ e₂

end QOU.Archimedean
