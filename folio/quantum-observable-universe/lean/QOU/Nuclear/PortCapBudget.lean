/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.PortCapRestated

/-!
# QOU.Nuclear.PortCapBudget — the port cap for any port budget, and without saturation

Companion to `QOU.Nuclear.PortCapRestated` and the proposal
`docs/audits/2026-12-15-port-cap-restatement.md`. The restated cap (a) fixes the budget at three
strand pairs (premise P1, the `K₄` reading of ⁴He). Reading W6 gives six ports. This file states
the cap for any budget `b`, so the two readings are instances of one theorem and differ only in
`b`, and it splits the cap into a bound (needs P1 and the budget only) and an equality (needs P2).

* `Budgeted w b`: only sets of at most `b` occupied bonds carry weight (P2 weakened to an
  inequality: at most `b` pairs are placed).
* `sum_occupancy_le_budget`, `sum_occupancy_le_degree`: with nonnegative weights, the shares sum
  to at most `b` times the total weight, and to at most `d` times it. **No saturation and no
  symmetry are needed for the cap as a bound.**
* `sum_occupancy_eq_budget_iff`: equality with `b` holds exactly when the placement is saturated.
  So P2 is equivalent to the cap being reached.
* `BudgetedStrandPlacement K b share` (premise class) with `budget_total_share_le` and
  `budget_share_le_one`; `SaturatedBudgetPlacement K b share` with `budget_total_share_eq`
  (total `min(b, d)`) and `budget_share_eq_one_of_le` (every bond full when `d ≤ b`).
* `saturatedStrandPlacement_iff`: `SaturatedStrandPlacement` of `PortCapRestated` is exactly the
  case `b = 3`.
* `min_budget_lt`: two budgets `b < b'` give different totals exactly at degrees `d > b`. With
  `b = 3` (P1) and `b' = 6` (W6) the readings agree for `d ≤ 3` and differ for every `d ≥ 4`.
  Which budget a bond draws on is not decided here.

Ring-first: an ordered commutative ring, no division, no inverse. No measured value enters any
proof. No `sorry`, no new axiom.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PortCapBudget

open Finset QOU.Nuclear.ThreeStrandPortCapDerivation QOU.Nuclear.PortCapRestated

section Bound

variable {K : Type*} [CommRing K] {d : ℕ}

/-- **Port budget `b`.** Only sets of at most `b` occupied bonds carry weight. -/
def Budgeted (w : Finset (Fin d) → K) (b : ℕ) : Prop :=
  ∀ S : Finset (Fin d), b < S.card → w S = 0

/-- A saturated placement of `m ≤ b` pairs respects the budget `b`. -/
theorem budgeted_of_saturated {w : Finset (Fin d) → K} {m b : ℕ} (hs : Saturated w m)
    (hm : m ≤ b) : Budgeted w b :=
  fun S hS => hs S (by omega)

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The cap as a bound, budget only.** With nonnegative weights and at most `b` pairs placed,
the shares sum to at most `b` times the total weight. No saturation, no symmetry. -/
theorem sum_occupancy_le_budget {w : Finset (Fin d) → K} (hw : ∀ S, 0 ≤ w S) {b : ℕ}
    (hb : Budgeted w b) : ∑ i, occupancy w i ≤ (b : K) * totalWeight w := by
  rw [sum_occupancy, totalWeight, Finset.mul_sum]
  refine Finset.sum_le_sum fun S _ => ?_
  by_cases h : b < S.card
  · rw [hb S h]; simp
  · exact mul_le_mul_of_nonneg_right (by exact_mod_cast Nat.le_of_not_lt h) (hw S)

/-- **P1 alone.** With nonnegative weights the shares sum to at most `d` times the total. -/
theorem sum_occupancy_le_degree {w : Finset (Fin d) → K} (hw : ∀ S, 0 ≤ w S) :
    ∑ i, occupancy w i ≤ (d : K) * totalWeight w := by
  refine sum_occupancy_le_budget hw fun S hS => ?_
  exfalso
  have := Finset.card_le_univ S
  rw [Fintype.card_fin] at this
  omega

/-- **The cap is reached exactly at saturation.** For a nonnegative placement within budget
`b`, the shares sum to `b` times the total weight if and only if the placement is saturated. -/
theorem sum_occupancy_eq_budget_iff {w : Finset (Fin d) → K} (hw : ∀ S, 0 ≤ w S) {b : ℕ}
    (hb : Budgeted w b) :
    ∑ i, occupancy w i = (b : K) * totalWeight w ↔ Saturated w b := by
  refine ⟨fun h => ?_, fun hs => sum_occupancy_eq hs⟩
  have hterm : ∀ S : Finset (Fin d), 0 ≤ ((b : K) - S.card) * w S := by
    intro S
    by_cases hS : b < S.card
    · rw [hb S hS, mul_zero]
    · exact mul_nonneg (sub_nonneg.mpr (by exact_mod_cast Nat.le_of_not_lt hS)) (hw S)
  have hzero : ∑ S : Finset (Fin d), ((b : K) - S.card) * w S = 0 := by
    simp only [sub_mul, Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [← totalWeight, ← sum_occupancy, h, sub_self]
  intro S hS
  have h0 := (Finset.sum_eq_zero_iff_of_nonneg fun T _ => hterm T).mp hzero S
    (Finset.mem_univ _)
  by_cases hlt : b < S.card
  · exact hb S hlt
  · have hpos : (0 : K) < (b : K) - S.card := by
      rw [sub_pos]; exact_mod_cast (lt_of_le_of_ne (Nat.le_of_not_lt hlt) hS)
    rcases (hw S).lt_or_eq with hgt | heq
    · exact absurd h0 (mul_pos hpos hgt).ne'
    · exact heq.symm

end Bound

/-! ## Premise classes for a budget `b` -/

section Classes

/-- **Budgeted placement.** For every degree `d` the shares are the occupancies of a
nonnegative placement of total weight `1` with at most `b` pairs, one per bond. -/
class BudgetedStrandPlacement (K : Type*) [CommRing K] [LinearOrder K] (b : ℕ)
    (share : (d : ℕ) → Fin d → K) : Prop where
  placement : ∀ d : ℕ, ∃ w : Finset (Fin d) → K, (∀ S, 0 ≤ w S) ∧ Budgeted w b ∧
    totalWeight w = 1 ∧ ∀ i : Fin d, share d i = occupancy w i

/-- **Saturated placement for budget `b`.** As above, with exactly `min(b, d)` pairs.
The edge budget is `b = 3`: a bond that is colour-neutral on its own uses at least two of a nucleon's
six ports, so at most three bonds are occupied, and three occupied bonds carry one pair each
(`QOU.Nuclear.NeutralBondBudget.card_occupied_le_three`, `ports_eq_two_of_card_three`; owner card
2026-12-27). Saturation for degree above three is the open part. -/
class SaturatedBudgetPlacement (K : Type*) [CommRing K] [LinearOrder K] (b : ℕ)
    (share : (d : ℕ) → Fin d → K) : Prop where
  placement : ∀ d : ℕ, ∃ w : Finset (Fin d) → K, (∀ S, 0 ≤ w S) ∧ Saturated w (min b d) ∧
    totalWeight w = 1 ∧ ∀ i : Fin d, share d i = occupancy w i

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {b : ℕ}
  {share : (d : ℕ) → Fin d → K}

/-- Saturation implies the budget. -/
instance (priority := 100) budgeted_of_saturatedBudget [h : SaturatedBudgetPlacement K b share] :
    BudgetedStrandPlacement K b share where
  placement d := by
    obtain ⟨w, hw0, hs, ht, hw⟩ := h.placement d
    exact ⟨w, hw0, budgeted_of_saturated hs (min_le_left b d), ht, hw⟩

/-- **Restated cap, bound form.** A nucleon hands out total share at most `b` and at most `d`. -/
theorem budget_total_share_le [h : BudgetedStrandPlacement K b share] (d : ℕ) :
    ∑ i, share d i ≤ (b : K) ∧ ∑ i, share d i ≤ (d : K) := by
  obtain ⟨w, hw0, hb, ht, hw⟩ := h.placement d
  simp only [hw]
  have h1 := sum_occupancy_le_budget hw0 hb
  have h2 := sum_occupancy_le_degree hw0 (w := w)
  rw [ht, mul_one] at h1 h2
  exact ⟨h1, h2⟩

/-- Every bond gets a share in `[0, 1]`. -/
theorem budget_share_mem [h : BudgetedStrandPlacement K b share] (d : ℕ) (i : Fin d) :
    0 ≤ share d i ∧ share d i ≤ 1 := by
  obtain ⟨w, hw0, _, ht, hw⟩ := h.placement d
  rw [hw]
  exact ⟨occupancy_nonneg hw0 i, ht ▸ occupancy_le_totalWeight hw0 i⟩

omit [IsStrictOrderedRing K] in
/-- **Restated cap, equality form.** Under saturation the total is `min(b, d)`. -/
theorem budget_total_share_eq [h : SaturatedBudgetPlacement K b share] (d : ℕ) :
    ∑ i, share d i = ((min b d : ℕ) : K) := by
  obtain ⟨w, _, hs, ht, hw⟩ := h.placement d
  simp only [hw]
  rw [sum_occupancy_eq hs, ht, mul_one]

/-- **Full weight at low degree.** Under saturation, a nucleon with at most `b` bonds gives
every bond share `1`. No symmetry. -/
theorem budget_share_eq_one_of_le [SaturatedBudgetPlacement K b share] {d : ℕ} (hd : d ≤ b)
    (i : Fin d) : share d i = 1 := by
  have hsum := budget_total_share_eq (K := K) (b := b) (share := share) d
  rw [min_eq_right hd] at hsum
  have hzero : ∑ j, (1 - share d j) = 0 := by
    rw [Finset.sum_sub_distrib, hsum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one, sub_self]
  have := (Finset.sum_eq_zero_iff_of_nonneg fun j _ =>
    sub_nonneg.mpr (budget_share_mem (b := b) d j).2).mp hzero i (Finset.mem_univ _)
  linarith

omit [IsStrictOrderedRing K] in
/-- `SaturatedStrandPlacement` of `PortCapRestated` is the budget `b = 3`. -/
theorem saturatedStrandPlacement_iff :
    SaturatedStrandPlacement K share ↔ SaturatedBudgetPlacement K 3 share :=
  ⟨fun h => ⟨h.placement⟩, fun h => ⟨h.placement⟩⟩

end Classes

/-! ## Two budgets -/

/-- Two budgets `b < b'` give the same total `min(·, d)` exactly when `d ≤ b`, and the larger
budget gives strictly more when `d > b`. -/
theorem min_budget_lt {b b' d : ℕ} (hbb : b < b') :
    (min b d = min b' d ↔ d ≤ b) ∧ (b < d → min b d < min b' d) := by
  constructor
  · constructor
    · intro h; by_contra hd; push_neg at hd; omega
    · intro hd; omega
  · intro hd; omega

/-- P1 (`b = 3`) and W6 (`b = 6`) agree at degree `d` exactly when `d ≤ 3`. -/
theorem min_three_eq_min_six_iff (d : ℕ) : min 3 d = min 6 d ↔ d ≤ 3 :=
  (min_budget_lt (by norm_num : 3 < 6)).1

end QOU.Nuclear.PortCapBudget
