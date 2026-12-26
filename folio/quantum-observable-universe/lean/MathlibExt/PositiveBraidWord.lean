/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.List.Count
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Algebra.BigOperators.Ring.List
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Positive braid words

Words in the letters `0, …, m - 1` that stand for products of the standard generators of the braid group on `m + 1` strands, without
inverses. `Eqv m w w'` says that `w` and `w'` have the same product in every monoid with elements that satisfy the braid relations.

* `Eqv.length_eq`, `Eqv.mem_iff`: such words have the same length and the same letters.
* `exists_normal`: **every positive word is equivalent to one that has a letter twice in a row, or that has the last letter `m - 1` at
  most once**.

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.PositiveBraidWord

/-- The braid relations for the elements `s 0, …, s (m - 1)` of a monoid. -/
structure Rel {M : Type*} [Monoid M] (m : ℕ) (s : ℕ → M) : Prop where
  far : ∀ i j, j < m → i + 1 < j → s i * s j = s j * s i
  braid : ∀ i, i + 1 < m → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)

/-- The same product in every monoid with elements that satisfy the braid relations. -/
def Eqv (m : ℕ) (w w' : List ℕ) : Prop := ∀ (M : Type) [Monoid M] (s : ℕ → M), Rel m s → (w.map s).prod = (w'.map s).prod

namespace Eqv

variable {m : ℕ} {w w' w'' : List ℕ}

lemma refl (w : List ℕ) : Eqv m w w := fun _ _ _ _ => rfl

lemma trans (h : Eqv m w w') (h' : Eqv m w' w'') : Eqv m w w'' := fun M _ s hs => (h M s hs).trans (h' M s hs)

lemma mono (h : Eqv m w w') : Eqv (m + 1) w w' := fun M _ s hs =>
  h M s ⟨fun i j hj => hs.far i j (by omega), fun i hi => hs.braid i (by omega)⟩

lemma congr (h : Eqv m w w') (u v : List ℕ) : Eqv m (u ++ w ++ v) (u ++ w' ++ v) := fun M _ s hs => by
  simp only [List.map_append, List.prod_append, h M s hs]

lemma length_eq (h : Eqv m w w') : w.length = w'.length := by
  have := h (Multiplicative ℕ) (fun _ => Multiplicative.ofAdd 1) ⟨fun _ _ _ _ => rfl, fun _ _ => rfl⟩
  simp only [List.map_const', List.prod_replicate, ← ofAdd_nsmul, nsmul_eq_mul, Nat.cast_id, mul_one] at this
  exact Multiplicative.ofAdd.injective this

lemma mem_iff (h : Eqv m w w') (i : ℕ) : i ∈ w ↔ i ∈ w' := by
  have key : ∀ w : List ℕ, (w.map fun j => if j = i then 0 else 1).prod = 0 ↔ i ∈ w := fun w => by
    rw [List.prod_eq_zero_iff, List.mem_map]
    constructor
    · rintro ⟨j, hj, h⟩
      by_cases e : j = i
      · exact e ▸ hj
      · rw [if_neg e] at h; exact absurd h one_ne_zero
    · exact fun h => ⟨i, h, if_pos rfl⟩
  have := h ℕ (fun j => if j = i then 0 else 1) ⟨fun _ _ _ _ => mul_comm _ _, fun j _ => by split_ifs <;> simp⟩
  rw [← key, ← key, this]

end Eqv

/-- A letter far from the others passes them. -/
lemma comm_far {M : Type*} [Monoid M] {m : ℕ} {s : ℕ → M} (hs : Rel (m + 1) s) {w : List ℕ} (hw : ∀ i ∈ w, i + 1 < m) :
    s m * (w.map s).prod = (w.map s).prod * s m := by
  induction w with
  | nil => simp
  | cons a w ih =>
    rw [List.map_cons, List.prod_cons, ← mul_assoc, ← hs.far a m (Nat.lt_succ_self m) (hw a List.mem_cons_self), mul_assoc,
      ih fun i hi => hw i (List.mem_cons_of_mem _ hi), mul_assoc]

/-- A word with a letter at least twice has two places without this letter between them. -/
lemma exists_split {a : ℕ} {w : List ℕ} (h : 2 ≤ w.count a) : ∃ u A v, w = u ++ (a :: A ++ [a]) ++ v ∧ a ∉ A := by
  obtain ⟨u, t, rfl⟩ := List.append_of_mem (List.count_pos_iff.1 (by omega : 0 < w.count a))
  by_cases h1 : a ∈ t
  · obtain ⟨A, v, e, hA⟩ : ∃ A v, t = A ++ a :: v ∧ a ∉ A := by
      clear h
      induction t with
      | nil => cases h1
      | cons b t ih =>
        by_cases hb : a = b
        · exact ⟨[], t, by rw [hb]; rfl, List.not_mem_nil⟩
        · obtain ⟨A, v, e, hA⟩ := ih ((List.mem_cons.1 h1).resolve_left hb)
          exact ⟨b :: A, v, by rw [e]; rfl, fun h => (List.mem_cons.1 h).elim hb hA⟩
    exact ⟨u, A, v, by rw [e]; simp, hA⟩
  · -- the second place is in the first part
    have h2 : a ∈ u := by
      by_contra h3
      rw [List.count_append, List.count_cons_self, List.count_eq_zero_of_not_mem h3, List.count_eq_zero_of_not_mem h1] at h
      omega
    obtain ⟨A, x, e, hA⟩ : ∃ A x, u = x ++ a :: A ∧ a ∉ A := by
      clear h
      induction u with
      | nil => cases h2
      | cons b u ih =>
        by_cases hb : a ∈ u
        · obtain ⟨A, x, e, hA⟩ := ih hb
          exact ⟨A, b :: x, by rw [e]; rfl, hA⟩
        · obtain rfl := (List.mem_cons.1 h2).resolve_right hb
          exact ⟨u, [], rfl, hb⟩
    exact ⟨x, A, t, by rw [e]; simp, hA⟩

/-- **The normal form of a positive word.** -/
theorem exists_normal (m : ℕ) (w : List ℕ) (hw : ∀ i ∈ w, i < m) :
    ∃ w', Eqv m w w' ∧ (∀ i ∈ w', i < m) ∧ ((∃ u i v, w' = u ++ [i, i] ++ v) ∨ w'.count (m - 1) ≤ 1) := by
  induction m generalizing w with
  | zero =>
    obtain rfl : w = [] := List.eq_nil_iff_forall_not_mem.2 fun i hi => absurd (hw i hi) (Nat.not_lt_zero i)
    exact ⟨[], .refl _, hw, Or.inr (by simp)⟩
  | succ m ihm =>
    rw [Nat.add_sub_cancel]
    induction hn : w.count m using Nat.strong_induction_on generalizing w with
    | _ n ihn =>
    subst hn
    by_cases h1 : w.count m ≤ 1
    · exact ⟨w, .refl _, hw, Or.inr h1⟩
    obtain ⟨u, A, v, rfl, hA⟩ := exists_split (by omega : 2 ≤ w.count m)
    have hu : ∀ i ∈ u, i < m + 1 := fun i hi => hw i (by simp [hi])
    have hv : ∀ i ∈ v, i < m + 1 := fun i hi => hw i (by simp [hi])
    have hAm : ∀ i ∈ A, i < m := fun i hi => lt_of_le_of_ne (Nat.lt_succ_iff.1 (hw i (by simp [hi]))) fun e => hA (e ▸ hi)
    obtain ⟨A', hE, hA', h⟩ := ihm A hAm
    have e1 : Eqv (m + 1) (u ++ (m :: A ++ [m]) ++ v) (u ++ (m :: A' ++ [m]) ++ v) :=
      Eqv.congr (by simpa using hE.mono.congr [m] [m]) u v
    rcases h with ⟨x, i, y, rfl⟩ | h
    · refine ⟨_, e1, fun j hj => ?_, Or.inl ⟨u ++ m :: x, i, y ++ [m] ++ v, by simp⟩⟩
      have : ∀ j ∈ x ++ [i, i] ++ y, j < m + 1 := fun j hj => (hA' j hj).trans (Nat.lt_succ_self m)
      simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hj this
      rcases hj with (hj | (rfl | hj) | rfl) | hj
      exacts [hu j hj, Nat.lt_succ_self _, this j hj, Nat.lt_succ_self _, hv j hj]
    by_cases h2 : m - 1 ∈ A'
    · -- the letter before the last is there once
      obtain ⟨B, C, rfl⟩ := List.append_of_mem h2
      have hm : m - 1 + 1 = m := by have := hA' (m - 1) h2; omega
      rw [List.count_append, List.count_cons_self] at h
      have hB : ∀ i ∈ B, i + 1 < m := fun i hi => by
        have := hA' i (by simp [hi])
        have h3 : m - 1 ∉ B := List.count_eq_zero.1 (by omega)
        have : i ≠ m - 1 := fun e => h3 (e ▸ hi)
        omega
      have hC : ∀ i ∈ C, i + 1 < m := fun i hi => by
        have := hA' i (by simp [hi])
        have h3 : m - 1 ∉ C := List.count_eq_zero.1 (by omega)
        have : i ≠ m - 1 := fun e => h3 (e ▸ hi)
        omega
      set w₁ := u ++ (B ++ [m - 1, m, m - 1] ++ C) ++ v with hw₁
      have e2 : Eqv (m + 1) (u ++ (m :: (B ++ (m - 1) :: C) ++ [m]) ++ v) w₁ := by
        refine Eqv.congr (fun M _ s hs => ?_) u v
        have hb := hs.braid (m - 1) (by omega)
        rw [hm] at hb
        simp only [List.map_cons, List.map_append, List.prod_cons, List.prod_append, List.map_nil, List.prod_nil, mul_one, ← mul_assoc]
        rw [comm_far hs hB, mul_assoc _ _ (s m), ← comm_far hs hC]
        have e : ∀ x y : M, x * s m * s (m - 1) * (s m * y) = x * (s (m - 1) * s m * s (m - 1)) * y := fun x y => by
          rw [hb]; simp only [mul_assoc]
        rw [e]
        simp only [mul_assoc]
      have hw₁' : ∀ i ∈ w₁, i < m + 1 := fun j hj => by
        simp only [hw₁, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hj
        rcases hj with (hj | (hj | rfl | rfl | rfl) | hj) | hj
        exacts [hu j hj, by have := hB j hj; omega, by omega, by omega, by omega, by have := hC j hj; omega, hv j hj]
      have hc : w₁.count m < (u ++ (m :: A ++ [m]) ++ v).count m := by
        have hBm : m ∉ B := fun h => by have := hB m h; omega
        have hCm : m ∉ C := fun h => by have := hC m h; omega
        have hne : m - 1 ≠ m := by omega
        simp only [hw₁, List.count_append, List.count_cons, List.count_nil, List.count_eq_zero_of_not_mem hA,
          List.count_eq_zero_of_not_mem hBm, List.count_eq_zero_of_not_mem hCm]
        simp [hne]
      obtain ⟨w', k1, k2, k3⟩ := ihn _ hc w₁ hw₁' rfl
      exact ⟨w', (e1.trans e2).trans k1, k2, k3⟩
    · -- all letters between commute with the last letter
      have hA2 : ∀ i ∈ A', i + 1 < m := fun i hi => by
        have := hA' i hi
        have : i ≠ m - 1 := fun e => h2 (e ▸ hi)
        omega
      refine ⟨u ++ [m, m] ++ (A' ++ v), e1.trans ?_, fun j hj => ?_, Or.inl ⟨_, _, _, rfl⟩⟩
      · have : Eqv (m + 1) (m :: A' ++ [m]) ([m, m] ++ A') := fun M _ s hs => by
          simp only [List.map_cons, List.map_append, List.prod_cons, List.prod_append, List.map_nil, List.prod_nil, mul_one]
          rw [mul_assoc, ← comm_far hs hA2, mul_assoc]
        simpa using this.congr u v
      · simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hj
        rcases hj with (hj | rfl | rfl) | hj | hj
        exacts [hu j hj, Nat.lt_succ_self _, Nat.lt_succ_self _, (hA' j hj).trans (Nat.lt_succ_self m), hv j hj]

end MathlibExt.PositiveBraidWord
