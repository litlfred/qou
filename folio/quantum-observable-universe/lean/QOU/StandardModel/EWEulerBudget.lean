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

/-! ## The budget as an integer linear program (q-ILP reading)

Replace the equality "the genera total `-χ`" by an inequality, the capacity
constraint `Σ g ≤ -χ(Σ₄) = 6`, and select carriers as the optimum of an
integer program: take as many distinct carriers of positive genus as the
capacity admits. The initial-segment condition is then no longer assumed: the
unique optimum is `{1, 2, 3}`. In the q-ILP reading (the generating function
`Σ_S q^{-cost(S)}` over feasible sets, whose leading term is the ILP optimum),
the optimal level contains exactly one set, so the q-weighted count at that
level is the single monomial `q^{-6}` and the optimum carries no spread at
any `q`. -/

/-- Any set of distinct positive genera within the capacity lies in `[1, 6]`. -/
theorem subset_Icc_of_capacity {S : Finset ℕ} (h0 : ∀ g ∈ S, 1 ≤ g)
    (hcap : ∑ g ∈ S, g ≤ negEuler) : S ⊆ Icc 1 6 := by
  intro g hg
  have hle : g ≤ ∑ x ∈ S, x := Finset.single_le_sum (f := fun x => x) (fun _ _ => Nat.zero_le _) hg
  rw [negEuler_eq] at hcap
  exact Finset.mem_Icc.mpr ⟨h0 g hg, by omega⟩

/-- Exhaustive form over the 64 subsets of `[1, 6]`. -/
theorem capacity_table :
    ∀ S ∈ (Icc 1 6 : Finset ℕ).powerset, ∑ g ∈ S, g ≤ negEuler →
      S.card ≤ 3 ∧ (S.card = 3 → S = {1, 2, 3}) := by
  decide

/-- **ILP optimum.** Distinct positive genera with total at most `-χ(Σ₄)`
    number at most three, and three is reached only by `{1, 2, 3}`. -/
theorem ilp_optimum {S : Finset ℕ} (h0 : ∀ g ∈ S, 1 ≤ g)
    (hcap : ∑ g ∈ S, g ≤ negEuler) :
    S.card ≤ 3 ∧ (S.card = 3 → S = {1, 2, 3}) :=
  capacity_table S (Finset.mem_powerset.mpr (subset_Icc_of_capacity h0 hcap)) hcap

/-- The optimal level of the q-ILP is a single set: exactly one feasible set
    of genera has three elements. -/
theorem ilp_optimal_level_unique :
    (((Icc 1 6 : Finset ℕ).powerset.filter
        (fun S => ∑ g ∈ S, g ≤ negEuler ∧ S.card = 3)).card = 1) := by
  decide

/-- **Maximality is needed.** Without it, the capacity admits other carrier
    sets, e.g. `{6}`, `{2, 4}`, `{1, 2}`. -/
theorem capacity_alone_not_enough :
    ∑ g ∈ ({6} : Finset ℕ), g ≤ negEuler ∧ ∑ g ∈ ({2, 4} : Finset ℕ), g ≤ negEuler ∧
    ∑ g ∈ ({1, 2} : Finset ℕ), g ≤ negEuler := by decide

end QOU.StandardModel.EWEulerBudget
