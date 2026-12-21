import Mathlib.Tactic.Linarith
import QOU.Nuclear.ContactDependentBudgetConjecture
import QOU.Nuclear.ThreeStrandPortCapDerivation

/-!
# The two port budgets of the production binding row clash

The binding row `tetrahedral_3d_simplicial` uses two rules for how much of a nucleon's binding
budget each bond receives:

* the **contact-count rule** (`BondShareIsContactCount`): every bond carries the same share `s`,
  and in the scored row `s` is one half at every contact;
* the **port cap** (`ThreeStrandPortCap`), whose derivation rests on the placement premises
  P1 (one strand pair per bond, three pairs per nucleon) and P2 (saturation).

This file proves, over an ordered commutative ring and without division, that the two rules
cannot both be read as statements about the same bonds:

1. `card_mul_share_eq_min` — under P1 + P2 alone (a saturated placement of `min(3, d)` pairs
   with total weight `1` on `d` bonds), if every bond has the same occupancy `s`, then
   `d · s = min(3, d)`. At the FCC bulk degree `12` this gives `12 · s = 3`
   (`twelve_mul_share_eq_three`), so the share one half (`2 · s = 1`) is impossible
   (`not_half_at_twelve`).
2. `placement_iff_budget_eq_three` — the contact-count rule with bulk budget `s · d = budget`
   at a bulk degree `d ≥ 3` admits a P1 + P2 placement realising it iff `budget = 3` (the
   converse needs `d` and `C(d, 3)` to be units, to build the uniform placement). Hence
   `half_share_forces_budget_six`: share one half at degree `12` is the budget `6` (the W6
   reading) and no P1 + P2 placement realises it.
3. `not_contactCount_and_portCap` — no share function satisfies both
   `BondShareIsContactCount` and `ThreeStrandPortCap`, since `cap3Strand 1 = 1` while
   `cap3Strand 4 ≠ 1`.

What this does not prove: which budget is right, or that the row is wrong to use both rules.
It shows only that a row using both must apply them to different objects (bond edges versus
capped simplex cells) with different budgets (`6` versus `3`), and should say so. No measured
value enters.
-/

namespace QOU.Nuclear.PortBudgetClash

open Finset QOU.Nuclear.CKMWebPortCapAndModeSum QOU.Nuclear.ThreeStrandPortCapDerivation
  QOU.Nuclear.ContactDependentBudgetConjecture QOU.Nuclear.ProductionBindingHypotheses

variable {K : Type*} [CommRing K]

/-- **P1 + P2 fix the total.** A saturated placement of `min(3, d)` pairs with total weight `1`
whose bonds all have occupancy `s` has `d · s = min(3, d)`. No symmetry premise is used. -/
theorem card_mul_share_eq_min {d : ℕ} {w : Finset (Fin d) → K} {s : K}
    (hs : Saturated w (min 3 d)) (htot : totalWeight w = 1) (hocc : ∀ i, occupancy w i = s) :
    (d : K) * s = ((min 3 d : ℕ) : K) := by
  have h := sum_occupancy_eq hs
  rw [htot, mul_one, Finset.sum_congr rfl fun i _ => hocc i, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h
  exact h

/-- At the FCC bulk degree `12`, P1 + P2 give `12 · s = 3`. -/
theorem twelve_mul_share_eq_three {w : Finset (Fin 12) → K} {s : K}
    (hs : Saturated w (min 3 12)) (htot : totalWeight w = 1) (hocc : ∀ i, occupancy w i = s) :
    (12 : K) * s = 3 := by
  have h := card_mul_share_eq_min hs htot hocc
  norm_num at h
  exact h

/-- **Share one half is impossible at degree 12 under P1 + P2.** -/
theorem not_half_at_twelve [LinearOrder K] [IsStrictOrderedRing K]
    {w : Finset (Fin 12) → K} {s : K}
    (hs : Saturated w (min 3 12)) (htot : totalWeight w = 1) (hocc : ∀ i, occupancy w i = s) :
    ¬ (2 * s = 1) := by
  intro h2
  have h := twelve_mul_share_eq_three hs htot hocc
  linarith

/-- **Contact-count rule versus P1 + P2.** Under `BondShareIsContactCount share s` with bulk
budget `s · d = budget` at bulk degree `d ≥ 3`, a saturated placement of `min(3, d)` pairs with
total weight `1` realising the bulk share exists iff `budget = 3`. The converse direction uses
the uniform placement, so it assumes `d` and `C(d, 3)` are units. -/
theorem placement_iff_budget_eq_three [LinearOrder K] [IsStrictOrderedRing K]
    {share : K → K} {s budget : K} [h : BondShareIsContactCount share s] {d : ℕ}
    (hbulk : s * d = budget) (hd : 3 ≤ d) (hu : IsUnit (d : K))
    (hc : IsUnit ((d.choose 3 : ℕ) : K)) :
    (∃ w : Finset (Fin d) → K, Saturated w (min 3 d) ∧ totalWeight w = 1 ∧
      ∀ i, occupancy w i = share d) ↔ budget = 3 := by
  have hmin : min 3 d = 3 := min_eq_left hd
  constructor
  · rintro ⟨w, hs, htot, hocc⟩
    have hocc' : ∀ i, occupancy w i = s := fun i => (hocc i).trans (h.share_eq _)
    have := card_mul_share_eq_min hs htot hocc'
    rw [hmin] at this
    rw [← hbulk, mul_comm]
    exact_mod_cast this
  · intro hb
    have hc' : IsUnit ((d.choose (min 3 d) : ℕ) : K) := by rw [hmin]; exact hc
    refine ⟨uniformPlacement d (min 3 d), uniformPlacement_saturated d _,
      uniformPlacement_total hc', fun i => ?_⟩
    have hd1 : 1 ≤ d := le_trans (by norm_num) hd
    rw [occupancy_eq_cap3Strand (uniformPlacement_saturated d _)
      (uniformPlacement_permInvariant d _) (uniformPlacement_total hc') hd1 hu i, h.share_eq]
    have hd0 : (0 : K) < d := by exact_mod_cast hd1
    have hinv : (d : K) * Ring.inverse (d : K) = 1 := Ring.mul_inverse_cancel _ hu
    have hipos : 0 < Ring.inverse (d : K) := ring_inverse_pos hu hd0
    have hd3 : (3 : K) ≤ d := by exact_mod_cast hd
    unfold cap3Strand
    rw [if_neg (not_le.mpr hd0), min_eq_right (by nlinarith)]
    -- `s = s · d · d⁻¹ = 3 · d⁻¹`
    calc 3 * Ring.inverse (d : K) = (s * d) * Ring.inverse (d : K) := by rw [hbulk, hb]
      _ = s := by rw [mul_assoc, hinv, mul_one]

/-- **The scored share one half at the FCC bulk is the W6 budget, which P1 + P2 exclude.**
Share `s` with `2 · s = 1` and bulk budget `s · 12 = budget` forces `budget = 6`, and then no
saturated placement of three pairs with total weight `1` realises the bulk share. -/
theorem half_share_forces_budget_six [LinearOrder K] [IsStrictOrderedRing K]
    {share : K → K} {s budget : K} [h : BondShareIsContactCount share s]
    (hhalf : 2 * s = 1) (hbulk : s * 12 = budget) :
    budget = 6 ∧ ¬ ∃ w : Finset (Fin 12) → K, Saturated w (min 3 12) ∧ totalWeight w = 1 ∧
      ∀ i, occupancy w i = share 12 := by
  refine ⟨by linear_combination (6 : K) * hhalf - hbulk, ?_⟩
  rintro ⟨w, hs, htot, hocc⟩
  exact not_half_at_twelve hs htot (fun i => (hocc i).trans (h.share_eq _)) hhalf

section Incompatible

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- `cap3Strand 1 = 1`. -/
theorem cap3Strand_one : cap3Strand (1 : K) = 1 := by
  unfold cap3Strand
  rw [if_neg (not_le.mpr one_pos), Ring.inverse_one, mul_one]
  exact min_eq_left (by norm_num)

/-- `cap3Strand 4 ≠ 1`, whether or not `4` is a unit of `K` (if it is not, `Ring.inverse 4 = 0`
and the cap is `0`). -/
theorem cap3Strand_four_ne_one : cap3Strand (4 : K) ≠ 1 := by
  unfold cap3Strand
  rw [if_neg (not_le.mpr (by norm_num))]
  by_cases hu : IsUnit (4 : K)
  · have hinv : (4 : K) * Ring.inverse 4 = 1 := Ring.mul_inverse_cancel _ hu
    have hipos : 0 < Ring.inverse (4 : K) := ring_inverse_pos hu (by norm_num)
    rw [min_eq_right (by nlinarith)]
    intro h3
    have : (3 : K) = 4 := by
      calc (3 : K) = 3 * ((4 : K) * Ring.inverse 4) := by rw [hinv, mul_one]
        _ = 4 * (3 * Ring.inverse 4) := by ring
        _ = 4 := by rw [h3, mul_one]
    norm_num at this
  · rw [Ring.inverse_non_unit _ hu, mul_zero, min_eq_right zero_le_one]
    exact zero_ne_one

/-- **The two rules cannot share one share function.** No `share : K → K` satisfies both the
contact-count rule (every bond the same share) and the three-strand port cap (read on natural
degrees), because the cap gives `1` at degree `1` and something else at degree `4`. A row that
uses both must apply them to different objects. -/
theorem not_contactCount_and_portCap (share : K → K) (s : K)
    [hc : BondShareIsContactCount share s]
    [hp : ThreeStrandPortCap K (fun n : ℕ => share (n : K))] : False := by
  have h1 := hp.share_eq 1
  have h4 := hp.share_eq 4
  simp only [Nat.cast_one, Nat.cast_ofNat] at h1 h4
  rw [hc.share_eq] at h1 h4
  exact cap3Strand_four_ne_one (h4.symm.trans (h1.trans cap3Strand_one))

end Incompatible

end QOU.Nuclear.PortBudgetClash
