import QOU.MassTheory.FiveTwoOffset.Signs
import QOU.Transcendental.MassTheory.FiveTwoOffset.Tower
import Mathlib.Topology.Order.IntermediateValue

/-!
# The 5₂ saddle-offset zero lies in its cut, with no tail hypothesis (bean qou-sdx1)

The offset `o(q) = c⁺(q) − c⁻(q)` is `offsetFormula` evaluated at the eighteen towers
(`FiveTwoOffset.Tower`). It is continuous on `[0, 1/10]`, positive at
`q_lo = 893108·10⁻⁷ = cutLo` and negative at `q_hi = 893109·10⁻⁷ = cutHi`, so it vanishes
strictly between them. The signs are the exact rational certificates
`offset_pos_lo` / `offset_neg_hi` (`QOU.Mass.FiveTwoOffset.Signs`); the tails they need are
the ones `eSum_facts` and `tower_facts` prove. This replaces the named hypothesis
`OffsetTailWithin` of `SaddleOffsetZeroCut.exists_zero_in_cut` for this `o`.

Archimedean step: T2 `offset_zero_in_cut` (intermediate value theorem on a real interval).
-/

namespace QOU.Transcendental.FiveTwoOffset

open QOU.Mass.FiveTwoOffset

/-- The 5₂ offset `c⁺ − c⁻` as a function of `q`. -/
noncomputable def offset (q : ℝ) : ℝ :=
  offsetFormula (fun k j => towerP k j q) (fun k j => towerM k j q)

/-- **The 5₂ offset zero is in the cut**: `o` is continuous on `[0, 1/10]`,
`o(893108·10⁻⁷) > 0`, `o(893109·10⁻⁷) < 0`, and `o` vanishes strictly between them. -/
theorem offset_zero_in_cut :
    ContinuousOn offset (Set.Icc 0 (1 / 10)) ∧
    0 < offset (893108 / 10 ^ 7) ∧ offset (893109 / 10 ^ 7) < 0 ∧
    ∃ q ∈ Set.Ioo (893108 / 10 ^ 7 : ℝ) (893109 / 10 ^ 7), offset q = 0 := by
  set I := Set.Icc (0 : ℝ) (1 / 10)
  have tf := fun {k j : ℕ} (hk : k ≤ 2) (hj : j ≤ 2) => tower_facts hk hj
  have hc : ContinuousOn offset I := by
    have cP : ∀ k j, k ≤ 2 → j ≤ 2 → ContinuousOn (towerP k j) I :=
      fun k j hk hj => (tf hk hj).2.1
    have cM : ∀ k j, k ≤ 2 → j ≤ 2 → ContinuousOn (towerM k j) I :=
      fun k j hk hj => (tf hk hj).2.2.1
    unfold offset offsetFormula
    have := cP 0 1 (by norm_num) (by norm_num); have := cP 0 2 (by norm_num) (by norm_num)
    have := cP 1 1 (by norm_num) (by norm_num); have := cP 1 2 (by norm_num) (by norm_num)
    have := cP 2 1 (by norm_num) (by norm_num); have := cP 2 2 (by norm_num) (by norm_num)
    have := cM 0 1 (by norm_num) (by norm_num); have := cM 0 2 (by norm_num) (by norm_num)
    have := cM 1 1 (by norm_num) (by norm_num); have := cM 1 2 (by norm_num) (by norm_num)
    have := cM 2 1 (by norm_num) (by norm_num); have := cM 2 2 (by norm_num) (by norm_num)
    fun_prop
  have hEb : ∀ q ∈ I, ∀ l n, 1 ≤ l → l ≤ 2 → n < 6 →
      Ball (eVals q l n) (∑ s ∈ Finset.range 19, eTerm l n s q) (25 / 18 * (1 / 5) ^ 20) := by
    intro q hq l n _ hl _
    have h := ((eSum_facts hl n).2 q hq).2.2.1 19
    first | exact h | simpa only [Nat.reduceAdd, Ball] using h
  have hpb : ∀ q ∈ I, ∀ k j, k ≤ 2 → j ≤ 2 →
      Ball ((fun k j => towerP k j q) k j) (∑ n ∈ Finset.range 6, termP (eVals q) q k j n)
        (1 / 10 ^ 12) := fun q hq k j hk hj => ((tf hk hj).2.2.2 q hq).1
  have hmb : ∀ q ∈ I, ∀ k j, k ≤ 2 → j ≤ 2 →
      Ball ((fun k j => towerM k j q) k j) (∑ n ∈ Finset.range 6, termM (eVals q) q k j n)
        (1 / 10 ^ 12) := fun q hq k j hk hj => ((tf hk hj).2.2.2 q hq).2.1
  have hlo : (893108 / 10 ^ 7 : ℝ) ∈ I := ⟨by norm_num, by norm_num⟩
  have hhi : (893109 / 10 ^ 7 : ℝ) ∈ I := ⟨by norm_num, by norm_num⟩
  have plo : 0 < offset (893108 / 10 ^ 7) :=
    offset_pos_lo ((tf (k := 0) (j := 0) (by norm_num) (by norm_num)).1 _ hlo) (hEb _ hlo) (hpb _ hlo) (hmb _ hlo)
  have phi : offset (893109 / 10 ^ 7) < 0 :=
    offset_neg_hi ((tf (k := 0) (j := 0) (by norm_num) (by norm_num)).1 _ hhi) (hEb _ hhi) (hpb _ hhi) (hmb _ hhi)
  refine ⟨hc, plo, phi, ?_⟩
  have hsub : Set.Icc (893108 / 10 ^ 7 : ℝ) (893109 / 10 ^ 7) ⊆ I :=
    Set.Icc_subset_Icc (by norm_num) (by norm_num)
  obtain ⟨q, hq, h0⟩ := intermediate_value_Icc' (by norm_num) (hc.mono hsub) ⟨phi.le, plo.le⟩
  refine ⟨q, ⟨lt_of_le_of_ne hq.1 ?_, lt_of_le_of_ne hq.2 ?_⟩, h0⟩
  · rintro rfl; exact absurd h0 plo.ne'
  · rintro rfl; exact absurd h0 phi.ne

end QOU.Transcendental.FiveTwoOffset
