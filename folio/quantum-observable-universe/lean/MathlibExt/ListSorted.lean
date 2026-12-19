/-
Copyright (c) 2018 Mario Carneiro. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jeremy Avigad, Mario Carneiro

Vendored into qou (2026-12-19) from Mathlib's `Mathlib/Data/List/Sort.lean`
at Mathlib v4.24.0 (rev f897ebcf72cd16f89ab4577d0c826cd14afaafc7).
Mathlib replaced the predicate `List.Sorted r l` (a synonym for
`List.Pairwise r l`) by `List.Pairwise` and the order-specific `List.SortedLE`
family, and then removed `List.Sorted` and its lemmas.  Many qou files still
state results with `List.Sorted`, so the predicate and the lemmas they use are
restated here, each proved from the current `List.Pairwise` API.  Four old
names (`Sorted.le_of_lt`, `Sorted.lt_of_le`, `sorted_lt_range`,
`sorted_le_range`) survive in Mathlib as deprecated aliases onto the
`SortedLT`/`SortedLE` family, so they are not restated.  The
type-class hypotheses use the current names (`Std.Total`, `Std.Antisymm`,
`Std.Irrefl`, `Std.Refl`).
-/
import Mathlib.Data.List.Sort
import Mathlib.Data.List.Pairwise
import Mathlib.Data.Finset.Sort

namespace List

section Sorted

variable {α : Type*} {r : α → α → Prop} {a : α} {l : List α}

/-- `Sorted r l` is the same as `List.Pairwise r l`, preferred in the case that `r`
  is a `<` or `≤`-like relation (transitive and antisymmetric or asymmetric). -/
def Sorted :=
  @Pairwise

instance decidableSorted [DecidableRel r] (l : List α) : Decidable (Sorted r l) :=
  List.instDecidablePairwise _

protected theorem Sorted.pairwise (h : Sorted r l) : Pairwise r l := h



@[simp]
theorem sorted_nil : Sorted r [] :=
  Pairwise.nil

theorem Sorted.of_cons : Sorted r (a :: l) → Sorted r l :=
  Pairwise.of_cons

theorem Sorted.tail {r : α → α → Prop} {l : List α} (h : Sorted r l) : Sorted r l.tail :=
  Pairwise.tail h

theorem rel_of_sorted_cons {a : α} {l : List α} : Sorted r (a :: l) → ∀ b ∈ l, r a b :=
  rel_of_pairwise_cons

theorem Sorted.cons {r : α → α → Prop} [IsTrans α r] {l : List α} {a b : α}
    (hab : r a b) (h : Sorted r (b :: l)) : Sorted r (a :: b :: l) :=
  Pairwise.cons (forall_mem_cons.2 ⟨hab, fun _ hx => _root_.trans hab <|
    rel_of_sorted_cons h _ hx⟩) h

theorem sorted_cons_cons {r : α → α → Prop} [IsTrans α r] {l : List α} {a b : α} :
    Sorted r (b :: a :: l) ↔ r b a ∧ Sorted r (a :: l) := by
  constructor
  · intro h
    exact ⟨rel_of_sorted_cons h _ mem_cons_self, Sorted.of_cons h⟩
  · rintro ⟨h, ha⟩
    exact Sorted.cons h ha

@[simp]
theorem sorted_cons {a : α} {l : List α} : Sorted r (a :: l) ↔ (∀ b ∈ l, r a b) ∧ Sorted r l :=
  pairwise_cons

theorem sorted_append {l₁ l₂ : List α} :
    Sorted r (l₁ ++ l₂) ↔ Sorted r l₁ ∧ Sorted r l₂ ∧ ∀ a ∈ l₁, ∀ b ∈ l₂, r a b :=
  pairwise_append

protected theorem Sorted.nodup {r : α → α → Prop} [Std.Irrefl r] {l : List α}
    (h : Sorted r l) : Nodup l :=
  Pairwise.nodup h

protected theorem Sorted.sublist {l₁ l₂ : List α} (h : Sorted r l₂) (hs : l₁ <+ l₂) :
    Sorted r l₁ :=
  Pairwise.sublist hs h

protected theorem Sorted.filter {l : List α} (f : α → Bool) (h : Sorted r l) :
    Sorted r (filter f l) :=
  Pairwise.sublist filter_sublist h

theorem eq_of_perm_of_sorted [Std.Antisymm r] {l₁ l₂ : List α} (hp : l₁ ~ l₂)
    (hs₁ : Sorted r l₁) (hs₂ : Sorted r l₂) : l₁ = l₂ :=
  Perm.eq_of_pairwise' hs₁ hs₂ hp

theorem Sorted.eq_of_mem_iff [Std.Antisymm r] [Std.Irrefl r] {l₁ l₂ : List α}
    (h₁ : Sorted r l₁) (h₂ : Sorted r l₂) (h : ∀ a : α, a ∈ l₁ ↔ a ∈ l₂) : l₁ = l₂ :=
  Pairwise.eq_of_mem_iff h₁ h₂ h

@[simp 1100]
theorem sorted_singleton (a : α) : Sorted r [a] :=
  pairwise_singleton r a



theorem Sorted.rel_get_of_lt {l : List α} (h : l.Sorted r) {a b : Fin l.length} (hab : a < b) :
    r (l.get a) (l.get b) :=
  Pairwise.rel_get_of_lt h hab

theorem Sorted.rel_get_of_le [Std.Refl r] {l : List α} (h : l.Sorted r) {a b : Fin l.length}
    (hab : a ≤ b) : r (l.get a) (l.get b) := by
  obtain rfl | hlt := Fin.eq_or_lt_of_le hab
  · exact Std.Refl.refl _
  · exact h.rel_get_of_lt hlt

theorem Sorted.insertionSort_eq [DecidableRel r] {l : List α} (h : Sorted r l) :
    insertionSort r l = l :=
  Pairwise.insertionSort_eq h

theorem Sorted.orderedInsert [DecidableRel r] [Std.Total r] [IsTrans α r] (a : α) (l : List α)
    (h : Sorted r l) : Sorted r (orderedInsert r a l) :=
  Pairwise.orderedInsert a l h

theorem sorted_insertionSort (r : α → α → Prop) [DecidableRel r] [Std.Total r] [IsTrans α r]
    (l : List α) : Sorted r (insertionSort r l) :=
  pairwise_insertionSort r l

end Sorted

end List

namespace Multiset

/-- The old `Multiset.sort_sorted r s`, with the relation before the multiset. -/
theorem sort_sorted {α : Type*} (r : α → α → Prop) [DecidableRel r] [IsTrans α r]
    [Std.Antisymm r] [Std.Total r] (s : Multiset α) : List.Sorted r (s.sort r) :=
  pairwise_sort s r

end Multiset

namespace Finset

/-- The old `Finset.sort_sorted r s`, with the relation before the finset. -/
theorem sort_sorted {α : Type*} (r : α → α → Prop) [DecidableRel r] [IsTrans α r]
    [Std.Antisymm r] [Std.Total r] (s : Finset α) : List.Sorted r (s.sort r) :=
  pairwise_sort s r

end Finset
