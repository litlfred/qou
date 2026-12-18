import QOU.Transcendental.MassTheory.SlotRealEvaluation
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.SlotCoeffBounds
import QOU.Core.CutLimit
import QOU.Core.SlotRatioBounds

/-!
# `SlotRealEvaluation`, step 2 of 4: `one_le_slotE`

Split from `QOU.Transcendental.MassTheory.SlotRealEvaluation` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SlotRealEvaluation.lean`, which holds step 1.

Archimedean step: T2 one_le_slotE
-/

set_option autoImplicit false
namespace QOU.Transcendental.SlotRealEvaluation
open Finset Filter QOU.Core.QPochhammerHornSplit QOU.Core.CutLimit

/-- **Positivity.** `E(x) ≥ 1` for `x ≥ 0`, so the slot logarithm `h log E(x)` is defined. -/
theorem one_le_slotE {p x : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (hx : 0 ≤ x) :
    1 ≤ slotE p x := by
  have hs := summable_slot hp0 hp1 x
  have h0 : slotCoeff p 0 * x ^ 0 = 1 := by
    rw [slotCoeff_eq_div]
    unfold qPochSelf
    rw [prod_range_zero]
    norm_num
  rw [← h0]
  exact hs.le_tsum 0 fun n _ => mul_nonneg (slotCoeff_nonneg hp0 hp1 n) (pow_nonneg hx n)

end QOU.Transcendental.SlotRealEvaluation
