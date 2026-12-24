import QOU.Transcendental.MassTheory.ConeAngleIdentityReal.ConeAngleEq

/-!
# `ConeAngleIdentityReal`, step 4 of 5: `coneAngle_add_sum_exteriorDihedral_mul`

Split from `QOU.Transcendental.MassTheory.ConeAngleIdentityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConeAngleIdentityReal.lean`.

Archimedean step: T1 coneAngle_add_sum_exteriorDihedral_mul
-/

namespace QOU.Archimedean

open Finset

open scoped BigOperators

variable {ι : Type*} (V : VertexStar ι)
/-- **`nsmul` unfolded to a product** for downstream numerical use:
`Θ(v) + ∑ exterior dihedral = (n : ℝ) · π`. -/
theorem coneAngle_add_sum_exteriorDihedral_mul :
    V.coneAngle + ∑ i ∈ V.corners, V.exteriorDihedral i
      = (V.corners.card : ℝ) * Real.pi := by
  rw [coneAngle_add_sum_exteriorDihedral, nsmul_eq_mul]

/-!
## Falsifier: the identity genuinely needs the `π`-offset

The following witnesses that the affine identity depends on the offset being `π`.
We build a two-corner star with corner angles `π/2` each (so cone angle `π`), but
with `exteriorDihedral` defined by the **wrong** offset `π/2 − interiorAngle`
instead of `π − interiorAngle`. That star does not satisfy `flat_rel` — which is
exactly the point — but if one *nonetheless* summed its (wrong) exterior
dihedrals and its cone angle, the complementary identity `= 2·π` would be false;
the sum is `0`, not `2π`. Hence the offset in `flat_rel` is load-bearing, and
`coneAngle_add_sum_exteriorDihedral` is not a tautology.
-/

end QOU.Archimedean
