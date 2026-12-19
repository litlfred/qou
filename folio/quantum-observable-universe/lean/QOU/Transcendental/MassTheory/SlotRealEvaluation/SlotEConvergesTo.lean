import QOU.Transcendental.MassTheory.SlotRealEvaluation.SlotESubPartialLe
import QOU.Transcendental.MassTheory.SlotRealEvaluation
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.SlotCoeffBounds
import QOU.Core.CutLimit
import QOU.Core.SlotRatioBounds

/-!
# `SlotRealEvaluation`, step 4 of 4: `slotE_convergesTo`

Split from `QOU.Transcendental.MassTheory.SlotRealEvaluation` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SlotRealEvaluation.lean`, which holds step 1.

Archimedean step: T2 slotE_convergesTo
-/

set_option autoImplicit false
namespace QOU.Transcendental.SlotRealEvaluation
open Finset Filter QOU.Core.QPochhammerHornSplit QOU.Core.CutLimit

/-- **`E(x)` as a located cut** (route (a) of the owner ruling 2026-11-30). The partial sums
converge to `slotE p x` in the sense of `QOU.Core.CutLimit.ConvergesTo`; the explicit rate is
`slotE_sub_partial_le`. -/
theorem slotE_convergesTo {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (x : ℝ) :
    ConvergesTo (fun N => ∑ n ∈ range N, slotCoeff p n * x ^ n) (slotE p x) := by
  have h : Tendsto (fun N => ∑ n ∈ range N, slotCoeff p n * x ^ n) atTop (nhds (slotE p x)) :=
    (summable_slot hp0 hp1 x).hasSum.tendsto_sum_nat
  apply convergesTo_of_tendstoEps
  intro ε hε
  have h1 := (tendsto_order.1 h).1 (slotE p x - ε) (by linarith)
  have h2 := (tendsto_order.1 h).2 (slotE p x + ε) (by linarith)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.and h2)
  exact ⟨N, fun n hn => abs_lt.mpr
    ⟨by linarith [(hN n hn).1], by linarith [(hN n hn).2]⟩⟩

end QOU.Transcendental.SlotRealEvaluation
