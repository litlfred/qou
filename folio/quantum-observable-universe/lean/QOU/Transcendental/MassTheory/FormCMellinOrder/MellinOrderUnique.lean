import QOU.Transcendental.MassTheory.FormCMellinOrder.MellinTerm

/-!
# `FormCMellinOrder`, step 3 of 14: `mellinOrder_unique`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T1 mellinOrder_unique
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **The power of `n` fixes the order.** If the `n = 2` Bose term carries `n^{−(k+1)} = n^{−3}`,
then `k = 2`. -/
theorem mellinOrder_unique {k : ℝ} (h : (2 : ℝ) ^ (k + 1) = (2 : ℝ) ^ (3 : ℝ)) : k = 2 := by
  have h1 := (Real.rpow_le_rpow_left_iff (x := 2) (by norm_num)).1 h.le
  have h2 := (Real.rpow_le_rpow_left_iff (x := 2) (by norm_num)).1 h.ge
  linarith

/-! ## §2 The dimension count in the per-loop plane (`d = 2`) -/

end FormCMellinOrder
end QOU.Archimedean
