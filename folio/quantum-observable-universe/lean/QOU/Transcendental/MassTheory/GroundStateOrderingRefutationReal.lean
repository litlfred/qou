import QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal.SortedV1ZCNonneg

/-!
# Ground-state ordering, convention C with `Real.sqrt` (Transcendental companion)

Split from `QOU.MassTheory.GroundStateOrderingRefutation` (bean `qou-dk7p`). That
file states the excised convention C in the square-root variable `t`, `q = t²`,
as `zCt t = t/(t²+1)`. This file keeps `zC q = √q/(q+1)` and its theorems under
their original names, reducing each to the `t` form via `√(t²) = t`.

The earlier steps of this file are a chain of modules under `GroundStateOrderingRefutationReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 prescribed_not_minimiser_A5_conventionC
-/

namespace QOU.MassTheory.GroundStateOrderingRefutation

/-- **The refutation under convention C**, in the shape this file
originally carried. -/
theorem prescribed_not_minimiser_A5_conventionC {t : ℝ} (ht : 1 < t)
    (hU : 0 ≤ Anum t - Bnum t * t ^ 12)
    (h23 : sharedV2 (t ^ 2) (zC (t ^ 2)) * sharedV3 (t ^ 2) (zC (t ^ 2)) ≠ 0) :
    ¬ (|prescribedV0 (t ^ 2) (zC (t ^ 2)) * prescribedV1 (t ^ 2) (zC (t ^ 2))
          * (sharedV2 (t ^ 2) (zC (t ^ 2)) * sharedV3 (t ^ 2) (zC (t ^ 2)))|
        ≤ |sortedV0 (t ^ 2) (zC (t ^ 2)) * sortedV1 (t ^ 2) (zC (t ^ 2))
          * (sharedV2 (t ^ 2) (zC (t ^ 2)) * sharedV3 (t ^ 2) (zC (t ^ 2)))|) := by
  rw [zC_sq_eq (lt_trans zero_lt_one ht)] at h23 ⊢
  exact prescribed_not_minimiser_A5_conventionC_t ht hU h23

end QOU.MassTheory.GroundStateOrderingRefutation
