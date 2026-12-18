import HeckeTemperleyLieb.PermLength

/-!
# The shortest permutation that carries one colouring to another

Step 3b of the any-ring faithfulness proof for the `𝔰𝔩₃` tower (bean `qou-phir`, PR #14505).

Fix a colouring `b` of `Fin (n + 1)`. The permutations `u` with `b ∘ u = c` form a coset of
the colour stabiliser of `b`. A permutation `w` is **`b`-sorted** when it is increasing on each
colour class of `b ∘ w`: `i < j` and `b (w i) = b (w j)` give `w i < w j`.

* `invCount_mul_swap_lt`: swapping the values at an inverted pair `i < j`, `w j < w i`, lowers
  the inversion count (an explicit injection of inversion sets that misses `(i, j)`).
* `eq_of_isSorted`: the coset has at most one `b`-sorted element.
* **`length_lt_of_isSorted`**: the `b`-sorted element of the coset is strictly shorter than
  every other element of it.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PermColourCoset

open Equiv Finset
open QOU.Hecke.Inversions QOU.Hecke.SymmetricCoxeter

variable {n : ℕ}

/-- The pair map behind `invCount_mul_swap_lt`: pairs with an entry strictly between `i` and
`j` are kept, all others are moved by the transposition `(i j)`. -/
def pairMap (i j : Fin n) (p : Fin n × Fin n) : Fin n × Fin n :=
  if (i < p.1 ∧ p.1 < j) ∨ (i < p.2 ∧ p.2 < j) then p
  else (Equiv.swap i j p.1, Equiv.swap i j p.2)

theorem pairMap_pairMap (i j : Fin n) (hij : i < j) (p : Fin n × Fin n) :
    pairMap i j (pairMap i j p) = p := by
  obtain ⟨a, b⟩ := p
  unfold pairMap
  by_cases h : (i < a ∧ a < j) ∨ (i < b ∧ b < j)
  · simp only [if_pos h]
  · simp only [if_neg h]
    have h' : ¬((i < Equiv.swap i j a ∧ Equiv.swap i j a < j) ∨
        (i < Equiv.swap i j b ∧ Equiv.swap i j b < j)) := by
      simp only [Equiv.swap_apply_def] at *
      split_ifs <;> subst_vars <;> simp_all
    simp only [if_neg h', Equiv.swap_apply_self]

theorem pairMap_mem (u : Perm (Fin n)) {i j : Fin n} (hij : i < j) (hu : u j < u i)
    {a b : Fin n} (hab : a < b) (hlt : u (Equiv.swap i j b) < u (Equiv.swap i j a)) :
    pairMap i j (a, b) ∈ (invSet u).erase (i, j) := by
  simp only [Finset.mem_erase, invSet, Finset.mem_filter, Finset.mem_univ, true_and, ne_eq,
    pairMap]
  simp only [Equiv.swap_apply_def] at hlt ⊢
  have hji : ¬ j < i := lt_asymm hij
  have hii : ¬ i < i := lt_irrefl i
  have hjj : ¬ j < j := lt_irrefl j
  split_ifs at hlt ⊢ <;> subst_vars <;>
    first
    | (exfalso; exact lt_asymm hlt hu)
    | (exfalso; exact lt_irrefl _ hlt)
    | (exfalso; simp_all; done)
    | (exfalso; simp only [Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega)
    | (refine ⟨fun h => ?_, ?_, ?_⟩ <;>
        (simp only [Prod.mk.injEq, Fin.lt_iff_val_lt_val, Fin.ext_iff] at *; omega))

/-- **Swapping the values at an inverted pair lowers the inversion count.** -/
theorem invCount_mul_swap_lt (u : Perm (Fin n)) {i j : Fin n} (hij : i < j)
    (hu : u j < u i) : invCount (u * Equiv.swap i j) < invCount u := by
  have hsub : (invSet (u * Equiv.swap i j)).card ≤ ((invSet u).erase (i, j)).card := by
    refine Finset.card_le_card_of_injOn (pairMap i j) (fun p hp => ?_) ?_
    · obtain ⟨a, b⟩ := p
      rw [Finset.mem_coe, invSet, Finset.mem_filter] at hp
      simp only [Finset.mem_univ, true_and, Perm.coe_mul, Function.comp_apply] at hp
      obtain ⟨hab, hlt⟩ := hp
      exact Finset.mem_coe.2 (pairMap_mem u hij hu hab hlt)
    · intro p _ p' _ h
      have := congrArg (pairMap i j) h
      rwa [pairMap_pairMap i j hij, pairMap_pairMap i j hij] at this
  have hmem : (i, j) ∈ invSet u := by
    simp only [invSet, Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨hij, hu⟩
  rw [Finset.card_erase_of_mem hmem] at hsub
  have hpos : 0 < (invSet u).card := Finset.card_pos.2 ⟨_, hmem⟩
  unfold invCount
  omega

/-! ### Sorted elements of a colour coset -/

variable {α : Type*}

/-- `w` is **`b`-sorted**: increasing on each colour class of `b ∘ w`. -/
def IsSorted (b : Fin n → α) (w : Perm (Fin n)) : Prop :=
  ∀ i j, i < j → b (w i) = b (w j) → w i < w j

/-- Two sorted elements of one colour coset agree below the first place they differ. -/
theorem not_lt_of_isSorted {b : Fin n → α} {u w : Perm (Fin n)} (hw : IsSorted b w)
    (hc : b ∘ ⇑u = b ∘ ⇑w) (i : Fin n) (hlow : ∀ k < i, u k = w k) : ¬ u i < w i := by
  intro hlt
  obtain ⟨k, hk⟩ := w.surjective (u i)
  have hck : b (w k) = b (w i) := by
    rw [hk]; exact congrFun hc i
  rcases lt_trichotomy k i with h | h | h
  · have := u.injective ((hlow k h).trans hk)
    exact absurd this (ne_of_lt h)
  · subst h; exact lt_irrefl _ (hk ▸ hlt)
  · have := hw i k h hck.symm
    rw [hk] at this
    exact lt_asymm hlt this

/-- **A colour coset has at most one sorted element.** -/
theorem eq_of_isSorted {b : Fin n → α} {u w : Perm (Fin n)} (hu : IsSorted b u)
    (hw : IsSorted b w) (hc : b ∘ ⇑u = b ∘ ⇑w) : u = w := by
  have key : ∀ m : ℕ, ∀ i : Fin n, (i : ℕ) = m → u i = w i := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro i hi
      have hlow : ∀ k < i, u k = w k := fun k hk =>
        ih k (by rw [← hi]; exact hk) k rfl
      rcases lt_trichotomy (u i) (w i) with h | h | h
      · exact absurd h (not_lt_of_isSorted hw hc i hlow)
      · exact h
      · exact absurd h (not_lt_of_isSorted hu hc.symm i fun k hk => (hlow k hk).symm)
  exact Equiv.ext fun i => key i i rfl

/-- **The sorted element of a colour coset is strictly the shortest.** -/
theorem invCount_lt_of_isSorted {b : Fin n → α} {w : Perm (Fin n)} (hw : IsSorted b w) :
    ∀ u : Perm (Fin n), b ∘ ⇑u = b ∘ ⇑w → u ≠ w → invCount w < invCount u := by
  intro u
  induction h : invCount u using Nat.strong_induction_on generalizing u with
  | _ m ih =>
    intro hc hne
    by_cases hs : IsSorted b u
    · exact absurd (eq_of_isSorted hs hw hc) hne
    · simp only [IsSorted, not_forall] at hs
      obtain ⟨i, j, hij, hb, hnlt⟩ := hs
      have hji : u j < u i := lt_of_le_of_ne (not_lt.1 hnlt) (fun e => by
        exact absurd (u.injective e) (ne_of_lt hij).symm)
      have hlt := invCount_mul_swap_lt u hij hji
      have hc' : b ∘ ⇑(u * Equiv.swap i j) = b ∘ ⇑w := by
        rw [← hc]
        funext k
        simp only [Function.comp_apply, Perm.coe_mul, Equiv.swap_apply_def]
        split_ifs with h1 h2
        · subst h1; exact hb.symm
        · subst h2; exact hb
        · rfl
      by_cases he : u * Equiv.swap i j = w
      · rw [← he, ← h]; exact hlt
      · have := ih _ (h ▸ hlt) (u * Equiv.swap i j) rfl hc' he
        omega

/-- The same in terms of Coxeter length on `S_{n+1}`. -/
theorem length_lt_of_isSorted {b : Fin (n + 1) → α} {w : Perm (Fin (n + 1))}
    (hw : IsSorted b w) (u : Perm (Fin (n + 1))) (hc : b ∘ ⇑u = b ∘ ⇑w) (hne : u ≠ w) :
    (permCoxeterSystem n).length w < (permCoxeterSystem n).length u := by
  rw [length_eq_invCount, length_eq_invCount]
  exact invCount_lt_of_isSorted hw u hc hne

end QOU.BraidKnot.PermColourCoset
