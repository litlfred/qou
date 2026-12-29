import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Does a count of states give an energy?

Bean `qou-phb0`. Two named hypotheses turn a count into an energy: `FlavourCountEnergy`, a positive multiple
of the logarithm of the number `C(2M, M - s)` of isospin states, and a shell energy for the shells with
`(N+1)(N+2)` places. Here `L` is any map with `L (a b) = L a + L b` on positive integers.

**Isospin.**
* `count_step`: the first step of the count is `L (M+1) - L M`.
* `no_fixed_isospin_energy`: an isospin energy that does not depend on `A` and is a count energy with one
  unit is zero. So the energy of one braid word, `f 2 - f 0`, is not of this kind for any unit.
* `ledger`: in the ruled law `B = E₀ (L free - L bound)`, a count that multiplies the free trace `a` times
  and the bound trace `b` times gives `E₀ (a - b) L count`. `ledger_pos`: this has the sign that
  `FlavourCountEnergy` asks for only if the count is in the free trace and not in the bound one.
* `ground_ignores_count`: the lowest energy does not see how many states a level has.

**Shells.**
* `filling_least`: the lowest places are filled first, for **every** increasing list of level energies. So
  the closed shells carry no energy.
* `shell_energy_linear`: if the energy is additive over quanta it is `N ω`.
* `closed_shell_energy`: then closed shells have `4 E = ω n (n+1) (n+2) (n+3)`, with `ω` free.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CountEnergyMaps

open Finset

section Isospin

variable {R : Type*} [CommRing R]

/-- The step of the count between isospin `0` and `1`: `C(2M, M-1) (M+1) = C(2M, M) M`. -/
theorem choose_step (m : ℕ) :
    (2 * (m + 1)).choose m * (m + 2) = (2 * (m + 1)).choose (m + 1) * (m + 1) := by
  have h := Nat.choose_succ_right_eq (2 * (m + 1)) m
  rw [show 2 * (m + 1) - m = m + 2 by omega] at h
  exact h.symm

theorem count_step (L : ℕ → R) (hL : ∀ a b, 0 < a → 0 < b → L (a * b) = L a + L b) (m : ℕ) :
    L ((2 * (m + 1)).choose (m + 1)) - L ((2 * (m + 1)).choose m) = L (m + 2) - L (m + 1) := by
  have h := congrArg L (choose_step m)
  rw [hL _ _ (Nat.choose_pos (by omega)) (by omega), hL _ _ (Nat.choose_pos (by omega)) (by omega)] at h
  linear_combination -h

/-- **An isospin energy that is the same for every size is not a count energy.** The unit is inside `L`.
The three sizes `m = 0, 1, 2` are enough: they give `L 4 = 3 e` and `L 4 = 2 L 2 = 2 e`. -/
theorem no_fixed_isospin_energy (L : ℕ → R) (hL : ∀ a b, 0 < a → 0 < b → L (a * b) = L a + L b) (e : R)
    (h : ∀ m : ℕ, L ((2 * (m + 1)).choose (m + 1)) - L ((2 * (m + 1)).choose m) = e) : e = 0 := by
  have s := fun m => (count_step L hL m).symm.trans (h m)
  have s0 := s 0
  have s1 := s 1
  have s2 := s 2
  have h1 := hL 1 1 one_pos one_pos
  have h4 := hL 2 2 two_pos two_pos
  norm_num at s0 s1 s2 h1 h4
  linear_combination s0 - s1 - s2 + h4 + h1

/-- **The count in the ruled law.** A count `c` multiplies the free trace `a` times and the bound trace `b`
times. -/
theorem ledger (L : R → R) (hL : ∀ x y, L (x * y) = L x + L y) (E₀ c F T : R) (a b : ℕ) :
    E₀ * (L (c ^ a * F) - L (c ^ b * T)) = E₀ * (L F - L T) + E₀ * ((a : R) - b) * L c := by
  have h1 : L 1 = 0 := by
    have := hL 1 1
    rw [mul_one] at this
    linear_combination -this
  have p : ∀ n : ℕ, L (c ^ n) = n * L c := by
    intro n
    induction n with
    | zero => simp [h1]
    | succ n ih => rw [pow_succ, hL, ih]; push_cast; ring
  rw [hL, hL, p, p]
  ring

/-- The unit `E₀ (a - b)` is positive only if the count is in the free trace alone. -/
theorem ledger_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {E₀ : K}
    (hE : 0 < E₀) (a b : Fin 2) : 0 < E₀ * (((a : ℕ) : K) - ((b : ℕ) : K)) ↔ a = 1 ∧ b = 0 := by
  fin_cases a <;> fin_cases b <;> simp [hE, hE.le]

/-- **The lowest energy does not see the number of states,** as long as each level has one. -/
theorem ground_ignores_count {ι K : Type*} [LinearOrder K] (s : Finset ι) (hs : s.Nonempty)
    (g : ι → ℕ) (hg : ∀ i ∈ s, 0 < g i) (e : ι → K) (ht : (s.sigma fun i => range (g i)).Nonempty) :
    (s.sigma fun i => range (g i)).inf' ht (fun x => e x.1) = s.inf' hs e := by
  apply le_antisymm
  · refine le_inf' _ _ fun i hi => ?_
    exact inf'_le (fun x : (_ : ι) × ℕ => e x.1) (mem_sigma.mpr ⟨hi, mem_range.mpr (hg i hi)⟩ :
      (⟨i, 0⟩ : (_ : ι) × ℕ) ∈ _)
  · exact le_inf' _ _ fun x hx => inf'_le e (mem_sigma.mp hx).1

end Isospin

section Shells

/-- **Filling from below is least for every increasing list of level energies.** -/
theorem filling_least {K : Type*} [AddCommGroup K] [LinearOrder K] [IsOrderedAddMonoid K] {e : ℕ → K}
    (he : Monotone e) (S : Finset ℕ) : ∑ i ∈ range S.card, e i ≤ ∑ i ∈ S, e i := by
  have hc : (range S.card \ S).card = (S \ range S.card).card := by
    have h1 := card_sdiff_add_card_inter (range S.card) S
    have h2 := card_sdiff_add_card_inter S (range S.card)
    rw [inter_comm] at h2
    rw [card_range] at h1
    omega
  rw [← sum_inter_add_sum_sdiff (range S.card) S, ← sum_inter_add_sum_sdiff S (range S.card),
    inter_comm S]
  refine add_le_add le_rfl ?_
  calc ∑ i ∈ range S.card \ S, e i ≤ (range S.card \ S).card • e S.card :=
        sum_le_card_nsmul _ _ _ fun i hi => he (mem_range.mp (mem_sdiff.mp hi).1).le
    _ = (S \ range S.card).card • e S.card := by rw [hc]
    _ ≤ _ := card_nsmul_le_sum _ _ _ fun i hi =>
        he (not_lt.mp fun h => (mem_sdiff.mp hi).2 (mem_range.mpr h))

variable {R : Type*} [CommRing R]

/-- An energy that is additive over quanta is linear in their number. -/
theorem shell_energy_linear (e : ℕ → R) (h : ∀ a b, e (a + b) = e a + e b) (N : ℕ) : e N = N * e 1 := by
  have h0 : e 0 = 0 := by
    have := h 0 0
    rw [add_zero] at this
    linear_combination -this
  induction N with
  | zero => simp [h0]
  | succ N ih => rw [h, ih]; push_cast; ring

/-- **The energy of closed shells up to one free number.** Every `ω` occurs, with `e N = N ω`. -/
theorem closed_shell_energy (ω : R) (n : ℕ) :
    4 * ∑ N ∈ range (n + 1), (((N : R) + 1) * (N + 2)) * (N * ω)
      = ω * (n * (n + 1) * (n + 2) * (n + 3)) := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

end Shells

#print axioms no_fixed_isospin_energy
#print axioms ledger
#print axioms ledger_pos
#print axioms ground_ignores_count
#print axioms filling_least
#print axioms closed_shell_energy
end QOU.Nuclear.CountEnergyMaps
