import QOU.Transcendental.MassTheory.ConeAngleIdentityReal.SumExteriorDihedralEq

/-!
# `ConeAngleIdentityReal`, step 2 of 5: `coneAngle_add_sum_exteriorDihedral`

Split from `QOU.Transcendental.MassTheory.ConeAngleIdentityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConeAngleIdentityReal.lean`.

Archimedean step: T1 coneAngle_add_sum_exteriorDihedral
-/

namespace QOU.Archimedean

open Finset

open scoped BigOperators

variable {ι : Type*} (V : VertexStar ι)
/-- **Rivin Lemma 1.2 (complementary form).** The cone angle and the total
exterior dihedral around an interior vertex are complementary in `n·π`.

This is the falsifiable identity: it fails if the `π`-offset in `flat_rel` is
wrong or if the incidence count `n = corners.card` is wrong.

`-- Ref: [rivin2003] Lemma 1.2` -/
theorem coneAngle_add_sum_exteriorDihedral :
    V.coneAngle + ∑ i ∈ V.corners, V.exteriorDihedral i
      = V.corners.card • Real.pi := by
  rw [sum_exteriorDihedral_eq]
  ring

end QOU.Archimedean
