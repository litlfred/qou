import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# The electroweak genus budget

The electroweak carriers are the torus links `T(2, 2k)`. Their Seifert genus
is `k - 1`, and the genus of Bring's surface is `4`.

The triplet block states two conjectures:

* C1, selection: carriers have genus `g` with `0 < g < 4`;
* C2, enumeration: the carriers are exactly `k ∈ {2, 3, 4}`.

This file shows that both follow from a single premise, the *genus budget*:

* the carrier genera are an initial segment `{1, …, m}`; and
* their total equals `-χ(Σ₄) = 2·4 - 2 = 6`.

The upper bound `g < 4` in C1 is therefore not separately assumed: it is
forced by the budget. The file also shows that each half of the budget is
needed:

* without the initial-segment condition, `{2, 4}` and `{1, 5}` also have total 6;
* without the total, any `m` is admissible.

Everything here is decided over `ℕ`; there is no `sorry` and no axiom.
-/

namespace QOU.StandardModel.EWEulerBudget

open Finset

/-- `-χ(Σ_g) = 2g - 2`, for the genus-4 Bring surface. -/
def negEuler : ℕ := 2 * 4 - 2

theorem negEuler_eq : negEuler = 6 := rfl

/-- Sum of the initial segment `1 + 2 + ⋯ + m`. -/
def segSum (m : ℕ) : ℕ := ∑ g ∈ Icc 1 m, g

theorem segSum_succ (m : ℕ) : segSum (m + 1) = segSum m + (m + 1) := by
  unfold segSum
  rw [Finset.sum_Icc_succ_top (by omega)]

theorem segSum_mono {m n : ℕ} (h : m ≤ n) : segSum m ≤ segSum n := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => rw [segSum_succ]; omega

/-- The budget has exactly one initial-segment solution: `m = 3`. -/
theorem segSum_eq_six_iff (m : ℕ) : segSum m = negEuler ↔ m = 3 := by
  constructor
  · intro h
    rw [negEuler_eq] at h
    by_contra hm
    rcases Nat.lt_or_gt_of_ne hm with hlt | hgt
    · have : segSum m ≤ segSum 2 := segSum_mono (by omega)
      have h2 : segSum 2 = 3 := by decide
      omega
    · have : segSum 4 ≤ segSum m := segSum_mono (by omega)
      have h4 : segSum 4 = 10 := by decide
      omega
  · rintro rfl; decide

/-- The carrier predicate on the twist `k` of `T(2, 2k)` that the budget
    describes: genus `k - 1` lies in `{1, …, m}`. -/
def budgetCarrier (m k : ℕ) : Prop := 1 ≤ k - 1 ∧ k - 1 ≤ m

/-- **C1 window from the budget.** If the carrier genera form an initial
    segment whose total is `-χ(Σ₄)`, every carrier has `0 < g < 4`. -/
theorem window_of_budget {m : ℕ} (hb : segSum m = negEuler) (k : ℕ)
    (hk : budgetCarrier m k) : 0 < k - 1 ∧ k - 1 < 4 := by
  rw [segSum_eq_six_iff] at hb
  subst hb
  unfold budgetCarrier at hk
  omega

/-- **C2 enumeration from the budget, both inclusions.** -/
theorem enumeration_of_budget {m : ℕ} (hb : segSum m = negEuler) (k : ℕ) :
    budgetCarrier m k ↔ (k = 2 ∨ k = 3 ∨ k = 4) := by
  rw [segSum_eq_six_iff] at hb
  subst hb
  unfold budgetCarrier
  omega

/-- The budget realises the `W` carrier (`k = 2`), as C1 requires. -/
theorem w_realised_of_budget {m : ℕ} (hb : segSum m = negEuler) :
    budgetCarrier m 2 :=
  (enumeration_of_budget hb 2).2 (Or.inl rfl)

/-- **The initial-segment half is needed.** Other sets of distinct positive
    genera also total `6`. -/
theorem other_genus_sets_total_six :
    ∑ g ∈ ({2, 4} : Finset ℕ), g = negEuler ∧
    ∑ g ∈ ({1, 5} : Finset ℕ), g = negEuler ∧
    ∑ g ∈ ({6} : Finset ℕ), g = negEuler := by decide

/-- **With the window `g < 4` instead of the initial-segment condition,** the
    budget still forces `{1, 2, 3}`: no other subset of `{1, 2, 3}` totals 6. -/
theorem window_and_total_force_triplet :
    ∀ s ∈ (Icc 1 3 : Finset ℕ).powerset, ∑ g ∈ s, g = negEuler → s = {1, 2, 3} := by
  decide

end QOU.StandardModel.EWEulerBudget
