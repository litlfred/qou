import QOU.Transcendental.MassTheory.ConeAngleIdentityReal.ConeAngleAddSumExteriorDihedral

/-!
# `ConeAngleIdentityReal`, step 3 of 5: `coneAngle_eq`

Split from `QOU.Transcendental.MassTheory.ConeAngleIdentityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConeAngleIdentityReal.lean`.

Archimedean step: T1 coneAngle_eq
-/

namespace QOU.Archimedean

open Finset

open scoped BigOperators

variable {ι : Type*} (V : VertexStar ι)
/-- **Cone angle solved for.** `Θ(v) = n·π − ∑ exterior dihedral.` -/
theorem coneAngle_eq :
    V.coneAngle = V.corners.card • Real.pi - ∑ i ∈ V.corners, V.exteriorDihedral i := by
  rw [sum_exteriorDihedral_eq]; ring

end QOU.Archimedean
