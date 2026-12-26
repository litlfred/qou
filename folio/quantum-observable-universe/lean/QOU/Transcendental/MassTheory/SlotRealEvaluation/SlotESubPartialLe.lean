import QOU.Transcendental.MassTheory.SlotRealEvaluation.OneLeSlotE
import QOU.Transcendental.MassTheory.SlotRealEvaluation
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.Normed.Group.InfiniteSum
import QOU.Core.SlotCoeffBounds
import QOU.Core.CutLimit
import QOU.Core.SlotRatioBounds

/-!
# `SlotRealEvaluation`, step 3 of 4: `slotE_sub_partial_le`

Split from `QOU.Transcendental.MassTheory.SlotRealEvaluation` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SlotRealEvaluation.lean`, which holds step 1.

Archimedean step: T2 slotE_sub_partial_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.SlotRealEvaluation
open Finset Filter QOU.Core.QPochhammerHornSplit QOU.Core.CutLimit

/-- **Certified remainder.** For `x ≥ 0` and `ρ = x r_{N+1} < 1`,
`0 ≤ E(x) − Σ_{n≤N} e_n xⁿ ≤ e_{N+1} x^{N+1} / (1 − ρ)`. -/
theorem slotE_sub_partial_le {p x : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (hx : 0 ≤ x) (N : ℕ)
    (hρ : x * slotRatio p (N + 1) < 1) :
    0 ≤ slotE p x - ∑ n ∈ range (N + 1), slotCoeff p n * x ^ n ∧
      slotE p x - ∑ n ∈ range (N + 1), slotCoeff p n * x ^ n ≤
        slotCoeff p (N + 1) * x ^ (N + 1) / (1 - x * slotRatio p (N + 1)) := by
  have hs := summable_slot hp0 hp1 x
  have hsplit := hs.sum_add_tsum_nat_add (N + 1)
  have hnn : ∀ i, 0 ≤ slotCoeff p i * x ^ i := fun i =>
    mul_nonneg (slotCoeff_nonneg hp0 hp1 i) (pow_nonneg hx i)
  have hE : slotE p x = ∑' n, slotCoeff p n * x ^ n := rfl
  have heq : slotE p x - ∑ n ∈ range (N + 1), slotCoeff p n * x ^ n =
      ∑' m, slotCoeff p (m + (N + 1)) * x ^ (m + (N + 1)) := by
    rw [hE, ← hsplit]
    ring
  rw [heq]
  refine ⟨tsum_nonneg fun m => hnn _, ?_⟩
  refine Real.tsum_le_of_sum_range_le (fun m => hnn _) fun M => ?_
  have h := slot_tail_le hp0 hp1 (isUnit_one_sub_sq_pow hp0 hp1) hx N M hρ
    (sub_pos.mpr hρ).ne'.isUnit
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h
  have e : ∑ m ∈ range M, slotCoeff p (m + (N + 1)) * x ^ (m + (N + 1)) =
      ∑ m ∈ range M, slotCoeff p (N + 1 + m) * x ^ (N + 1 + m) :=
    sum_congr rfl fun m _ => by rw [add_comm m (N + 1)]
  rw [e]
  exact h

end QOU.Transcendental.SlotRealEvaluation
