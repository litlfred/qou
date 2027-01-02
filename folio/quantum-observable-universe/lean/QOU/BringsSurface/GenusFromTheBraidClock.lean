import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination
import QOU.BringsSurface.GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge

/-!
# One crossing and the two roots of the full turn

`N = n + 1` strands, crossings `s 0, …, s (n-1)`, `δ = s 0 ⋯ s (n-1)`, `ε = δ · s 0`.

* `run_shift`, `root_pow`: in every monoid with the braid relations `δ s_i = s_{i+1} δ` and
  `ε^(N-1) = δ^N`. So `δ` and `ε` are two roots of one element, the full turn
  (`ascPow_eq_halfTwist_sq` in the corpus says that `δ^N` is the full turn).
* `root_cycle`, `order_root`, `generates`: on `N ≥ 3` places a full cycle `c` and the exchange `t` of two
  neighbours on it have a product that is a cycle of length `N - 1`, and `c`, `t` generate all permutations.
* `fixes_iff_neighbours`, `triple_unique`: conversely, if `c t` leaves a place fixed, then `t` exchanges two
  neighbours, and any two such pairs `(c, t)` are conjugate by one permutation.
* `riemann_hurwitz_eq_tower`: the count of Riemann and Hurwitz for the orders `2, N - 1, N` and the group of all
  permutations is the canonical degree of the power-sum curve.
* `full_cycle_keeps_no_block`: a full cycle keeps no proper block of places. So `δ` is not among the
  permutations that keep each of several strands apart.

Not here: the surface itself. Its existence is cited in the note
`docs/audits/2027-01-02-genus-from-the-braid-clock.md`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.GenusFromTheBraidClock

section Braid

variable {M : Type*} [Monoid M] (s : ℕ → M)

/-- The product `s 0 ⋯ s (k-1)`. -/
def run (k : ℕ) : M := ((List.range k).map s).prod

theorem run_succ (k : ℕ) : run s (k + 1) = run s k * s k := by
  simp [run, List.range_succ]

variable {s} {n : ℕ} (far : ∀ i j, i + 2 ≤ j → j < n → s i * s j = s j * s i)
  (braid : ∀ i, i + 1 < n → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1))

include far in
theorem run_comm {k j : ℕ} (hk : k + 1 ≤ j) (hj : j < n) : run s k * s j = s j * run s k := by
  induction k with
  | zero => simp [run]
  | succ k ih => rw [run_succ, mul_assoc, far k j (by omega) hj, ← mul_assoc, ih (by omega), mul_assoc]

include far braid in
/-- `δ s_i = s_{i+1} δ`. -/
theorem run_shift {i k : ℕ} (hi : i + 1 < k) (hk : k ≤ n) : run s k * s i = s (i + 1) * run s k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rcases Nat.lt_or_ge (i + 1) k with h | h
    · rw [run_succ, mul_assoc, ← far i k (by omega) (by omega), ← mul_assoc, ih h (by omega), mul_assoc]
    · obtain rfl : k = i + 1 := by omega
      have c := run_comm far (k := i) (j := i + 1) le_rfl (by omega)
      have b := braid i (by omega)
      rw [run_succ, run_succ]
      calc run s i * s i * s (i + 1) * s i = run s i * (s i * s (i + 1) * s i) := by simp only [mul_assoc]
        _ = run s i * s (i + 1) * (s i * s (i + 1)) := by rw [b]; simp only [mul_assoc]
        _ = _ := by rw [c]; simp only [mul_assoc]

include far braid in
theorem run_pow_shift {j : ℕ} (hj : j < n) : run s n ^ j * s 0 = s j * run s n ^ j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ', mul_assoc, ih (by omega), ← mul_assoc, run_shift far braid hj le_rfl, mul_assoc]

include far braid in
theorem root_pow_aux {k : ℕ} (hk : k < n) :
    s 0 * (run s n * s 0) ^ k = run s (k + 1) * run s n ^ k := by
  induction k with
  | zero => simp [run]
  | succ k ih =>
    rw [pow_succ, ← mul_assoc, ih (by omega), run_succ s (k + 1), mul_assoc, mul_assoc,
      ← run_pow_shift far braid hk, pow_succ]
    simp only [mul_assoc]

include far braid in
/-- **Two roots of one element:** `(δ s₀)^n = δ^(n+1)`, in every monoid with the braid relations. -/
theorem root_pow (hn : 1 ≤ n) : (run s n * s 0) ^ n = run s n ^ (n + 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [pow_succ' (run s (m + 1) * s 0) m, mul_assoc, root_pow_aux far braid (Nat.lt_succ_self m),
    ← pow_succ', ← pow_succ']

end Braid

section Places

open Equiv Equiv.Perm Finset

variable {α : Type*} [Fintype α] [DecidableEq α] {c : Perm α}

theorem moves (h : c.support = univ) (x : α) : c x ≠ x := mem_support.1 (h ▸ mem_univ x)

theorem step_twice (hc : c.IsCycle) (h : c.support = univ) (h3 : 3 ≤ Fintype.card α) (x : α) :
    c (c x) ≠ x := by
  intro e
  have hs : c.support ⊆ {x, c x} := by
    intro y _
    obtain ⟨i, hi⟩ := hc.exists_pow_eq (moves h x) (moves h y)
    have key : ∀ i : ℕ, (c ^ i) x = x ∨ (c ^ i) x = c x := by
      intro i
      induction i with
      | zero => exact Or.inl rfl
      | succ i ih =>
        rw [pow_succ', Perm.mul_apply]
        rcases ih with h' | h' <;> rw [h']
        · exact Or.inr rfl
        · exact Or.inl e
    rw [← hi]
    simpa using key i
  have := card_le_card hs
  rw [h, card_univ] at this
  exact absurd (this.trans card_le_two) (by omega)

/-- The product of an exchange of neighbours and a full cycle is a cycle. -/
theorem root_cycle (hc : c.IsCycle) (h : c.support = univ) (h3 : 3 ≤ Fintype.card α) (x : α) :
    (swap x (c x) * c).IsCycle :=
  hc.swap_mul (moves h x) (step_twice hc h h3 x)

/-- Its length is `N - 1`. -/
theorem order_root (hc : c.IsCycle) (h : c.support = univ) (h3 : 3 ≤ Fintype.card α) (x : α) :
    orderOf (swap x (c x) * c) = Fintype.card α - 1 := by
  rw [(root_cycle hc h h3 x).orderOf, support_swap_mul_eq _ _ (step_twice hc h h3 x), h,
    card_sdiff_of_subset (subset_univ _), card_univ, card_singleton]

theorem order_full (hc : c.IsCycle) (h : c.support = univ) : orderOf c = Fintype.card α := by
  rw [hc.orderOf, h, card_univ]

/-- One exchange of neighbours and the full cycle generate all permutations. -/
theorem generates (hc : c.IsCycle) (h : c.support = univ) (x : α) :
    Subgroup.closure ({c, swap x (c x)} : Set (Perm α)) = ⊤ :=
  closure_cycle_adjacent_swap hc h x

omit [Fintype α] in
/-- If `c` moves every place, then `c` after an exchange leaves a place fixed only for neighbours. -/
theorem fixes_iff_neighbours (h : ∀ x, c x ≠ x) (a b : α) :
    (∃ x, (c * swap a b) x = x) ↔ b = c a ∨ a = c b := by
  constructor
  · rintro ⟨x, hx⟩
    rw [Perm.mul_apply] at hx
    by_cases ha : x = a
    · subst ha; rw [swap_apply_left] at hx; exact Or.inr hx.symm
    by_cases hb : x = b
    · subst hb; rw [swap_apply_right] at hx; exact Or.inl hx.symm
    rw [swap_apply_of_ne_of_ne ha hb] at hx
    exact absurd hx (h x)
  · rintro (rfl | rfl)
    · exact ⟨c a, by rw [Perm.mul_apply, swap_apply_right]⟩
    · exact ⟨c b, by rw [Perm.mul_apply, swap_apply_left]⟩

/-- **The pair is unique up to renaming the places.** -/
theorem triple_unique {c' : Perm α} (hc : c.IsCycle) (h : c.support = univ) (hc' : c'.IsCycle)
    (h' : c'.support = univ) (a a' : α) :
    ∃ g : Perm α, g * c * g⁻¹ = c' ∧ g * swap a (c a) * g⁻¹ = swap a' (c' a') := by
  obtain ⟨g, hg⟩ := isConj_iff.1 (hc.isConj hc' (by rw [h, h']))
  obtain ⟨i, hi⟩ := hc'.exists_pow_eq (moves h' (g a)) (moves h' a')
  have e : (c' ^ i * g) * c * (c' ^ i * g)⁻¹ = c' := by
    rw [mul_inv_rev, show c' ^ i * g * c * (g⁻¹ * (c' ^ i)⁻¹) = c' ^ i * (g * c * g⁻¹) * (c' ^ i)⁻¹ by group, hg]
    group
  refine ⟨c' ^ i * g, e, ?_⟩
  have e1 : (c' ^ i * g) a = a' := hi
  have e2 : (c' ^ i * g) (c a) = c' a' := by
    rw [← Perm.mul_apply, mul_inv_eq_iff_eq_mul.1 e, Perm.mul_apply, e1]
  rw [← swap_apply_apply, e1, e2]

/-- **A full cycle keeps no proper block.** -/
theorem full_cycle_keeps_no_block (hc : c.IsCycle) (h : c.support = univ) {B : Set α} (hB : B.Nonempty)
    (hk : ∀ x ∈ B, c x ∈ B) : B = Set.univ := by
  obtain ⟨b, hb⟩ := hB
  refine Set.eq_univ_of_forall fun y => ?_
  obtain ⟨i, rfl⟩ := hc.exists_pow_eq (moves h b) (moves h y)
  induction i with
  | zero => exact hb
  | succ i ih => rw [pow_succ', Perm.mul_apply]; exact hk _ ih

end Places

open QOU.BringsSurface.GeneralizedBringTowerAndMinimalHyperbolicN5UniquenessBridge in
/-- **Riemann and Hurwitz for the orders `2, N - 1, N`** and the group of all `N!` permutations, without
fractions: the canonical degree is that of the power-sum curve. -/
theorem riemann_hurwitz_eq_tower (N : ℕ) (hN : 2 ≤ N) :
    (N.factorial : ℤ) * (2 * (N - 1) * N - (2 * (N - 1) + 2 * N + (N - 1) * N))
      = bringTwoGMinusTwo N * (2 * (N - 1) * N) := by
  obtain ⟨n, rfl⟩ : ∃ n, N = n + 2 := ⟨N - 2, by omega⟩
  have h := (bring_adjunction_even_and_cleared_euler (R := ℤ) (n + 2)).2.1
  rw [bringDegree, show n + 2 - 2 = n by omega, bringAdjunctionShiftTwice] at h
  rw [Nat.factorial_succ, Nat.factorial_succ]
  push_cast at h ⊢
  linear_combination (-((n : ℤ) + 1) * (n + 2)) * h

end QOU.BringsSurface.GenusFromTheBraidClock
