import QOU.MassTheory.ConeAngleIdentity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `ConeAngleIdentityReal`, step 1 of 5: `sum_exteriorDihedral_eq`

Split from `QOU.Transcendental.MassTheory.ConeAngleIdentityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConeAngleIdentityReal.lean`.

Archimedean step: T1 sum_exteriorDihedral_eq
-/

namespace QOU.Archimedean

open Finset

open scoped BigOperators

/-- **The star of an interior vertex** of a Euclidean cone triangulation.

`corners` indexes the incident triangles (equivalently, the incident edges, in
cyclic bijection). `interiorAngle i` is the corner angle of triangle `i` at the
vertex; `exteriorDihedral i` is the exterior dihedral at the corresponding edge;
`coneAngle` is the total angle `Θ(v)` around the vertex.

The two geometric facts are carried as fields:
* `cone_eq`  — the cone angle is the sum of the corner angles;
* `flat_rel` — the exterior dihedral is `π` minus the interior contribution. -/
structure VertexStar (ι : Type*) where
  /-- Incident triangles / edges of the vertex star. -/
  corners : Finset ι
  /-- Corner (interior) angle at the vertex contributed by each incident triangle. -/
  interiorAngle : ι → ℝ
  /-- Exterior dihedral angle at each incident edge. -/
  exteriorDihedral : ι → ℝ
  /-- Total cone angle `Θ(v)` around the vertex. -/
  coneAngle : ℝ
  /-- Cone angle = sum of the corner angles. -/
  cone_eq : coneAngle = ∑ i ∈ corners, interiorAngle i
  /-- Flat relation: exterior dihedral = `π` − interior contribution. -/
  flat_rel : ∀ i ∈ corners, exteriorDihedral i = Real.pi - interiorAngle i

variable {ι : Type*} (V : VertexStar ι)

/-- **Rivin Lemma 1.2 (exterior-sum form).** The total exterior dihedral around
an interior vertex equals `n·π` minus the cone angle, where `n` is the number of
incident corners.

`-- Ref: [rivin2003] Lemma 1.2` -/
theorem sum_exteriorDihedral_eq :
    ∑ i ∈ V.corners, V.exteriorDihedral i
      = V.corners.card • Real.pi - V.coneAngle := by
  rw [V.cone_eq]
  exact sum_pi_sub_eq V.corners Real.pi V.interiorAngle V.exteriorDihedral V.flat_rel

end QOU.Archimedean
