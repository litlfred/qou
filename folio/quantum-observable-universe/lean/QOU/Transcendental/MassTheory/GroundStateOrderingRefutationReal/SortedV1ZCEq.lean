import QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal.CMinusZCPos

/-!
# `GroundStateOrderingRefutationReal`, step 5 of 7: `sortedV1_zC_eq`

Split from `QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GroundStateOrderingRefutationReal.lean`.

Archimedean step: T3 sortedV1_zC_eq
-/

namespace QOU.MassTheory.GroundStateOrderingRefutation

theorem sortedV1_zC_eq {t : ℝ} (ht : 1 < t) :
    sortedV1 (t ^ 2) (zC (t ^ 2)) = (Anum t - Bnum t * t ^ 12) / (K t * t ^ 6) := by
  rw [zC_sq_eq (lt_trans zero_lt_one ht)]
  exact sortedV1_zCt_eq ht

end QOU.MassTheory.GroundStateOrderingRefutation
