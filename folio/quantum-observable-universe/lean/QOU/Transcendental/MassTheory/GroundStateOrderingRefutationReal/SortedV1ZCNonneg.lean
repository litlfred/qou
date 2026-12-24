import QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal.SortedV1ZCEq

/-!
# `GroundStateOrderingRefutationReal`, step 6 of 7: `sortedV1_zC_nonneg`

Split from `QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GroundStateOrderingRefutationReal.lean`.

Archimedean step: T3 sortedV1_zC_nonneg
-/

namespace QOU.MassTheory.GroundStateOrderingRefutation

theorem sortedV1_zC_nonneg {t : ℝ} (ht : 1 < t)
    (hU : 0 ≤ Anum t - Bnum t * t ^ 12) :
    0 ≤ sortedV1 (t ^ 2) (zC (t ^ 2)) := by
  rw [zC_sq_eq (lt_trans zero_lt_one ht)]
  exact sortedV1_zCt_nonneg ht hU

end QOU.MassTheory.GroundStateOrderingRefutation
