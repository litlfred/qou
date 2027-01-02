import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Sigma
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic
import MathlibExt.MagicNumbers

/-!
# The filling of least energy, and when it is unique

Shells `k = 1, …, N` with `d k` states each have increasing energies `E k`. `n` identical fermions
occupy `n` different states.

* `lowest_iff`: a set of occupied states has the least energy among the sets of its size exactly when no
  empty state lies below an occupied one.
* `unique_iff_closed`: this set is unique exactly when `n` is the number of states in the first `K` shells,
  for some `K`.
* `exists_unique_iff_closed`: there is exactly one set of `n` states of least energy exactly for these `n`.
* `magic_iff`: for the seven capacities `2, 6, 12, 8, 22, 32, 44` these `n` are `0` and the seven magic numbers.

The sets of least energy index the Schubert cells of the Grassmannian of `r`-dimensional subspaces of the
shell that is being filled, where `r` is the number of fermions in it. The Grassmannian is the lowest fixed
component of the action of the multiplicative group on the Grassmannian of `n`-dimensional subspaces of all
states, graded by the energy. It has one cell exactly when it has no cohomology above degree `0`. This
step is classical (Białynicki-Birula; Schubert) and not formalised here.

The capacities are an input. Their partial sums are the magic numbers, so `magic_iff` says nothing about why
the shells have these sizes.
-/

set_option autoImplicit false

namespace QOU.Nuclear.LowestFilling

open Finset

variable {N : ℕ} (d : Fin N → ℕ)

/-- The states of the shells: shell `k` has `d k` states. -/
abbrev Orbital := Σ k : Fin N, Fin (d k)

variable {d} {Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]

/-- The energy of a set of occupied states, when every state of shell `k` has energy `E k`. -/
def energy (E : Fin N → Γ) (S : Finset (Orbital d)) : Γ := ∑ x ∈ S, E x.1

/-- `S` has the least energy among the sets of the same size. -/
def Lowest (E : Fin N → Γ) (S : Finset (Orbital d)) : Prop :=
  ∀ T : Finset (Orbital d), T.card = S.card → energy E S ≤ energy E T

/-- Exchange: a set has the least energy if and only if no empty state lies below an occupied one. -/
theorem lowest_iff (E : Fin N → Γ) (S : Finset (Orbital d)) :
    Lowest E S ↔ ∀ x ∈ S, ∀ y ∉ S, E x.1 ≤ E y.1 := by
  constructor
  · intro h x hx y hy
    have hne : y ∉ S.erase x := fun hm => hy (mem_of_mem_erase hm)
    have h1 := h (insert y (S.erase x)) (by
      rw [card_insert_of_notMem hne, card_erase_of_mem hx]
      have := card_pos.2 ⟨x, hx⟩; omega)
    unfold energy at h1
    rw [sum_insert hne, ← add_sum_erase S (fun x => E x.1) hx] at h1
    exact le_of_add_le_add_right h1
  · intro h T hT
    unfold energy
    rw [← sum_inter_add_sum_sdiff S T, ← sum_inter_add_sum_sdiff T S, inter_comm T S]
    refine add_le_add_right ?_ _
    have hc : (S \ T).card = (T \ S).card := by
      have h1 := card_inter_add_card_sdiff S T
      have h2 := card_inter_add_card_sdiff T S
      rw [inter_comm T S] at h2; omega
    rcases (S \ T).eq_empty_or_nonempty with h0 | h0
    · rw [h0, card_empty] at hc; rw [h0, card_eq_zero.1 hc.symm]
    · obtain ⟨x, hx, hmax⟩ := exists_max_image (S \ T) (fun x => E x.1) h0
      calc ∑ x ∈ S \ T, E x.1 ≤ (S \ T).card • E x.1 := sum_le_card_nsmul _ _ _ hmax
        _ = (T \ S).card • E x.1 := by rw [hc]
        _ ≤ ∑ y ∈ T \ S, E y.1 := card_nsmul_le_sum _ _ _ fun y hy =>
          h x (mem_sdiff.1 hx).1 y (mem_sdiff.1 hy).2

/-- The number of states in the first `K` shells. -/
def closed (d : Fin N → ℕ) (K : ℕ) : ℕ := ∑ k with k.1 < K, d k

def first (d : Fin N → ℕ) (K : ℕ) : Finset (Orbital d) := univ.filter fun x => x.1.1 < K

theorem card_first (K : ℕ) : (first d K).card = closed d K := by
  have : first d K = (univ.filter fun k : Fin N => k.1 < K).sigma fun k => (univ : Finset (Fin (d k))) := by
    ext x; simp [first]
  rw [this, card_sigma]; simp [closed]

/-- **The set of least energy is unique exactly when the shells close.** -/
theorem unique_iff_closed (E : Fin N → Γ) (hE : StrictMono E) (S : Finset (Orbital d)) (h : Lowest E S) :
    (∀ T : Finset (Orbital d), T.card = S.card → Lowest E T → T = S) ↔ ∃ K, S.card = closed d K := by
  constructor
  · intro hu
    rcases S.eq_empty_or_nonempty with h0 | h0
    · exact ⟨0, by rw [h0]; simp [closed]⟩
    obtain ⟨x, hx, hmax⟩ := exists_max_image S (fun x => x.1) h0
    refine ⟨x.1.1 + 1, ?_⟩
    rw [← card_first]
    congr 1
    have hl := (lowest_iff E S).1 h
    ext y
    simp only [first, mem_filter, mem_univ, true_and]
    refine ⟨fun hy => Nat.lt_succ_of_le (hmax y hy), fun hy => ?_⟩
    by_contra hn
    have hxy : x.1 ≤ y.1 := hE.le_iff_le.1 (hl x hx y hn)
    have hey : y.1 = x.1 := le_antisymm (Nat.lt_succ_iff.1 hy) hxy
    have hne : y ∉ S.erase x := fun hm => hn (mem_of_mem_erase hm)
    have hc : (insert y (S.erase x)).card = S.card := by
      rw [card_insert_of_notMem hne, card_erase_of_mem hx]
      have := card_pos.2 ⟨x, hx⟩; omega
    have he : energy E (insert y (S.erase x)) = energy E S := by
      unfold energy
      rw [sum_insert hne, hey, add_sum_erase S (fun x => E x.1) hx]
    have := hu _ hc fun T hT => he ▸ h T (hT.trans hc)
    exact hn (this ▸ mem_insert_self _ _)
  · rintro ⟨K, hK⟩
    have key : ∀ T : Finset (Orbital d), T.card = closed d K → Lowest E T → T = first d K := by
      intro T hT hl
      have hl := (lowest_iff E T).1 hl
      rw [← card_first] at hT
      by_cases hs : T ⊆ first d K
      · exact eq_of_subset_of_card_le hs hT.ge
      · obtain ⟨x, hx, hxn⟩ := not_subset.1 hs
        refine (eq_of_subset_of_card_le (fun y hy => ?_) hT.le).symm
        by_contra hn
        have h1 : x.1 ≤ y.1 := hE.le_iff_le.1 (hl x hx y hn)
        have h2 : y.1.1 < K := (mem_filter.1 hy).2
        exact hxn (mem_filter.2 ⟨mem_univ _, lt_of_le_of_lt h1 h2⟩)
    intro T hT hl
    rw [key T (hT.trans hK) hl, key S hK h]

/-- The numbers of states of the seven major shells. -/
def capacity : Fin 7 → ℕ := ![2, 6, 12, 8, 22, 32, 44]

theorem magic_iff (n : ℕ) : (∃ K, n = closed capacity K) ↔ n = 0 ∨ n ∈ MagicNumbers.magicSet := by
  have h : ∀ K, closed capacity K = closed capacity (min K 7) := fun K => by
    unfold closed
    congr 1
    ext k
    simp only [mem_filter, mem_univ, true_and, lt_min_iff]
    exact ⟨fun h => ⟨h, k.2⟩, fun h => h.1⟩
  constructor
  · rintro ⟨K, rfl⟩
    rw [h]
    have : min K 7 ≤ 7 := min_le_right _ _
    interval_cases min K 7 <;> decide
  · intro hn
    have : ∃ K ∈ range 8, n = closed capacity K := by
      rcases hn with rfl | hn
      · decide
      · revert n; decide
    exact this.imp fun _ h => h.2

/-- Exactly one set of `n` states has the least energy if and only if `n` is a number of states of full shells. -/
theorem exists_unique_iff_closed (E : Fin N → Γ) (hE : StrictMono E) (n : ℕ) :
    (∃! S : Finset (Orbital d), S.card = n ∧ Lowest E S) ↔ ∃ K, n = closed d K := by
  constructor
  · rintro ⟨S, ⟨rfl, h⟩, hu⟩
    exact (unique_iff_closed E hE S h).1 fun T hT hl => hu T ⟨hT, hl⟩
  · rintro ⟨K, rfl⟩
    obtain ⟨S, hS, hmin⟩ := exists_min_image (powersetCard (closed d K) (univ : Finset (Orbital d)))
      (energy E) ⟨first d K, mem_powersetCard.2 ⟨subset_univ _, card_first K⟩⟩
    have hc := (mem_powersetCard.1 hS).2
    have h : Lowest E S := fun T hT =>
      hmin T (mem_powersetCard.2 ⟨subset_univ _, hT.trans hc⟩)
    exact ⟨S, ⟨hc, h⟩, fun T hT => (unique_iff_closed E hE S h).2 ⟨K, hc⟩ T (hT.1.trans hc.symm) hT.2⟩

/-- **The fillings of least energy.** The criterion, the numbers with exactly one filling, and the seven
capacities. -/
theorem lowest_filling (E : Fin N → Γ) (hE : StrictMono E) :
    (∀ S : Finset (Orbital d), Lowest E S ↔ ∀ x ∈ S, ∀ y ∉ S, E x.1 ≤ E y.1) ∧
      (∀ n, (∃! S : Finset (Orbital d), S.card = n ∧ Lowest E S) ↔ ∃ K, n = closed d K) ∧
      ∀ n, (∃ K, n = closed capacity K) ↔ n = 0 ∨ n ∈ MagicNumbers.magicSet :=
  ⟨lowest_iff E, exists_unique_iff_closed E hE, magic_iff⟩

end QOU.Nuclear.LowestFilling
