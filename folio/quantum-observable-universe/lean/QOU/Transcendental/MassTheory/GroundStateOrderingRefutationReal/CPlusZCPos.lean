import QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal.ZCLtSelf

/-!
# `GroundStateOrderingRefutationReal`, step 3 of 7: `cPlus_zC_pos`

Split from `QOU.Transcendental.MassTheory.GroundStateOrderingRefutationReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GroundStateOrderingRefutationReal.lean`.

Archimedean step: T3 cPlus_zC_pos
-/

namespace QOU.MassTheory.GroundStateOrderingRefutation

theorem cPlus_zC_pos {q : ℝ} (hq : 1 < q) : 0 < cPlus q (zC q) := by
  have zC_nonneg {q : ℝ} (hq : 0 < q) : 0 ≤ zC q := by
    unfold zC
    exact div_nonneg (Real.sqrt_nonneg q) (by linarith)
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  refine cPlus_pos hq0 (lt_of_lt_of_le ?_ (zC_nonneg hq0))
  simpa using inv_pos.mpr hq0

end QOU.MassTheory.GroundStateOrderingRefutation
