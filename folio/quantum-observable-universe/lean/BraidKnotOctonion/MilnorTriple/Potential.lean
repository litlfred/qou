import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-!
# Sums and potentials along a cycle of a permutation

For a permutation that acts on a finite set as one cycle:

* `sum_orbit` : a sum over the set is a sum along the cycle from any starting point;
* `exists_potential` : a function whose sum over the set vanishes is a difference
  `v (π p) - v p`.
-/

namespace BraidKnotOctonion.MilnorTriple

open Finset

variable {α : Type*} {π : Equiv.Perm α} {s : Finset α} {a : α} {A : Type*} [AddCommGroup A]

theorem sum_orbit (h : π.IsCycleOn s) (ha : a ∈ s) (f : α → A) :
    ∑ p ∈ s, f p = ∑ n ∈ range s.card, f ((π ^ n) a) := by
  symm
  refine sum_nbij (fun n => (π ^ n) a) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro n _
    exact (h.1.perm_pow n).mapsTo ha
  · intro n hn k hk e
    have := (h.pow_apply_eq_pow_apply ha).1 e
    exact Nat.ModEq.eq_of_lt_of_lt this (mem_range.1 hn) (mem_range.1 hk)
  · intro b hb
    obtain ⟨n, hn, e⟩ := h.exists_pow_eq ha hb
    exact ⟨n, by simpa using hn, e⟩

theorem exists_potential [DecidableEq α] (h : π.IsCycleOn s) (f : α → A) (hf : ∑ p ∈ s, f p = 0) :
    ∃ v : α → A, ∀ p ∈ s, v (π p) = v p + f p := by
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨0, by simp⟩
  have ex : ∀ p : α, ∃ n, p ∈ s → n < s.card ∧ (π ^ n) a = p := by
    intro p
    by_cases hp : p ∈ s
    · obtain ⟨n, hn, e⟩ := h.exists_pow_eq ha hp
      exact ⟨n, fun _ => ⟨hn, e⟩⟩
    · exact ⟨0, fun h => absurd h hp⟩
  choose k hk using ex
  refine ⟨fun p => ∑ n ∈ range (k p), f ((π ^ n) a), fun p hp => ?_⟩
  obtain ⟨h1, h2⟩ := hk p hp
  have hp' : π p ∈ s := h.1.mapsTo hp
  obtain ⟨h3, h4⟩ := hk (π p) hp'
  have h5 : (π ^ (k p + 1)) a = π p := by rw [pow_succ', Equiv.Perm.mul_apply, h2]
  have h6 : ∑ n ∈ range (k p + 1), f ((π ^ n) a) = ∑ n ∈ range (k p), f ((π ^ n) a) + f p := by
    rw [sum_range_succ, h2]
  simp only
  rw [← h6]
  rcases Nat.lt_or_ge (k p + 1) s.card with hl | hl
  · have := (h.pow_apply_eq_pow_apply ha).1 (h4.trans h5.symm)
    rw [Nat.ModEq.eq_of_lt_of_lt this h3 hl]
  · have e : k p + 1 = s.card := by omega
    have h7 : (π ^ (k (π p))) a = (π ^ 0) a := by
      rw [h4, ← h5, e, h.pow_card_apply ha, pow_zero, Equiv.Perm.one_apply]
    have := (h.pow_apply_eq_pow_apply ha).1 h7
    rw [Nat.ModEq.eq_of_lt_of_lt this h3 (by omega), e, ← sum_orbit h ha, hf, sum_range_zero]

/-- A function constant along the steps of a permutation is constant on its cycles. -/
theorem eq_of_sameCycle {C : Type*} {f : α → C} (hf : ∀ p, f (π p) = f p) {p q : α}
    (h : π.SameCycle p q) : f p = f q := by
  obtain ⟨n, rfl⟩ := h
  have h1 : ∀ (n : ℕ) p, f ((π ^ n) p) = f p := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => intro p; rw [pow_succ', Equiv.Perm.mul_apply, hf, ih]
  cases n with
  | ofNat n => simpa using (h1 n p).symm
  | negSucc n =>
    have := h1 (n + 1) ((π ^ Int.negSucc n) p)
    rwa [zpow_negSucc, Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this

end BraidKnotOctonion.MilnorTriple
