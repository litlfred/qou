import QOU.MassTheory.GroundStateOrderingRefutation
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `GroundStateOrderingRefutationReal`, step 1 of 7: `zC_sq_eq`

Split from `QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GroundStateOrderingRefutationReal.lean`.

Archimedean step: T3 zC_sq_eq
-/

namespace QOU.MassTheory.GroundStateOrderingRefutation

/-- Convention C, `z = √q/(q+1)`: excised by the owner ruling of
2026-08-15, retained here only as a cross-check. -/
noncomputable def zC (q : ℝ) : ℝ := Real.sqrt q / (q + 1)

theorem zC_sq_eq {t : ℝ} (ht : 0 < t) : zC (t ^ 2) = zCt t := by
  unfold zC zCt
  rw [Real.sqrt_sq ht.le]

end QOU.MassTheory.GroundStateOrderingRefutation
