/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CycleCountSwap

set_option autoImplicit false

/-!
# Smoothing the crossings of a diagram: how the number of cycles changes

A family of permutations `S A` of a finite set, `A` running through the finite subsets of a set of
crossings. Taking the crossing `x` out of `A` multiplies by the transposition of `a x` and `c x`:
`S A = S (insert x A) * swap (a x) (c x)`. For a link diagram, `S A` is the successor map of the diagram
in which the crossings outside of `A` are smoothed, and its cycles are the components.

* `numCycles_empty_le`: `S ∅` has at most `|A|` more cycles than `S A`.
* `numCycles_le_empty`: if two different cycles of `S A` meet at no crossing or at two crossings at least, then
  `S ∅` has at least as many cycles as `S A`. For a diagram in the plane: **a diagram has at least as many
  Seifert circles as components.**

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LinkDiagram

open Equiv Equiv.Perm CombinatorialMapEuler CycleCountSwap

variable {V X : Type*} [Fintype V] [DecidableEq V] [DecidableEq X]

/-- **A smoothing family**: taking out the crossing `x` multiplies by the transposition of `a x`, `c x`. -/
structure Smoothing (S : Finset X → Perm V) (a c : X → V) : Prop where
  ne : ∀ x, a x ≠ c x
  smooth : ∀ A x, x ∉ A → S A = S (insert x A) * swap (a x) (c x)

/-- **Different cycles meet an even number of times**, in the form used here: a crossing of two different
cycles is not the only one. -/
def EvenCrossings (S : Finset X → Perm V) (a c : X → V) : Prop :=
  ∀ A, ∀ x ∈ A, ¬ (S A).SameCycle (a x) (c x) → ∃ y ∈ A, y ≠ x ∧
    ((S A).SameCycle (a x) (a y) ∧ (S A).SameCycle (c x) (c y) ∨
      (S A).SameCycle (a x) (c y) ∧ (S A).SameCycle (c x) (a y))

variable {S : Finset X → Perm V} {a c : X → V}

omit [Fintype V] in
lemma Smoothing.erase (h : Smoothing S a c) {A : Finset X} {x : X} (hx : x ∈ A) :
    S (A.erase x) = S A * swap (a x) (c x) := by
  have := h.smooth (A.erase x) x (Finset.notMem_erase x A)
  rwa [Finset.insert_erase hx] at this

lemma Smoothing.numCycles_erase_le (h : Smoothing S a c) {A : Finset X} {x : X} (hx : x ∈ A) :
    numCycles (S (A.erase x)) ≤ numCycles (S A) + 1 := by
  rw [h.erase hx]
  by_cases hs : (S A).SameCycle (a x) (c x)
  · rw [numCycles_mul_swap_of_sameCycle _ (h.ne x) hs]
  · have := numCycles_mul_swap_of_not_sameCycle _ hs
    omega

/-- Every smoothing adds at most one cycle. -/
theorem Smoothing.numCycles_empty_le (h : Smoothing S a c) (A : Finset X) :
    numCycles (S ∅) ≤ numCycles (S A) + A.card := by
  induction A using Finset.induction_on with
  | empty => simp
  | insert x A hx ih =>
    have := h.numCycles_erase_le (Finset.mem_insert_self x A)
    rw [Finset.erase_insert hx] at this
    rw [Finset.card_insert_of_notMem hx]
    omega

/-- Multiplying by the transposition of two points of different cycles puts them into one cycle, and points
that were in one cycle stay in one cycle. -/
lemma sameCycle_mul_swap_of_not {π : Perm V} {p r : V} (h : ¬ π.SameCycle p r) :
    (π * swap p r).SameCycle p r := by
  by_contra hn
  have h1 := numCycles_mul_swap_of_not_sameCycle π h
  have h2 := numCycles_mul_swap_of_not_sameCycle (π * swap p r) hn
  rw [mul_assoc, swap_mul_self, mul_one] at h2
  omega

omit [DecidableEq V] in
/-- The cycle relation of a product with a transposition is contained in every equivalence relation that contains
the old one and joins the two points. -/
lemma rel_of_sameCycle {ρ : Perm V} (r : Setoid V) (hρ : ∀ x, r x (ρ x)) {x y : V}
    (h : ρ.SameCycle x y) : r x y := by
  obtain ⟨n, -, rfl⟩ := h.exists_pow_eq'
  clear h
  induction n with
  | zero => exact r.refl _
  | succ n ih => rw [pow_succ']; exact r.trans ih (hρ _)

/-- If the two points are in one cycle after the multiplication, then nothing that was joined is torn. -/
lemma sameCycle_mul_swap {π : Perm V} {p r : V} (h : ¬ π.SameCycle p r) {x y : V} (hxy : π.SameCycle x y) :
    (π * swap p r).SameCycle x y := by
  have hj := sameCycle_mul_swap_of_not h
  refine rel_of_sameCycle (SameCycle.setoid (π * swap p r)) (fun z => ?_) hxy
  change (π * swap p r).SameCycle z (π z)
  by_cases h1 : z = p
  · subst h1
    have : (π * swap z r) r = π z := by simp
    exact this ▸ hj.trans (sameCycle_apply_right.2 (SameCycle.refl _ _))
  by_cases h2 : z = r
  · subst h2
    have : (π * swap p z) p = π z := by simp
    exact this ▸ hj.symm.trans (sameCycle_apply_right.2 (SameCycle.refl _ _))
  have : (π * swap p r) z = π z := by simp [swap_apply_of_ne_of_ne h1 h2]
  exact this ▸ sameCycle_apply_right.2 (SameCycle.refl _ _)

/-- **A diagram in the plane has at least as many Seifert circles as components.** -/
theorem Smoothing.numCycles_le_empty (h : Smoothing S a c) (he : EvenCrossings S a c) (A : Finset X) :
    numCycles (S A) ≤ numCycles (S ∅) := by
  induction hn : A.card using Nat.strong_induction_on generalizing A with
  | _ n ih =>
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact le_rfl
  have hc := Finset.card_erase_lt_of_mem hx
  by_cases hs : (S A).SameCycle (a x) (c x)
  · have h1 := ih _ (hn ▸ hc) (A.erase x) rfl
    rw [h.erase hx, numCycles_mul_swap_of_sameCycle _ (h.ne x) hs] at h1
    omega
  · obtain ⟨y, hy, hyx, hj⟩ := he A x hx hs
    have hy' : y ∈ A.erase x := Finset.mem_erase.2 ⟨hyx, hy⟩
    have hc' := Finset.card_erase_lt_of_mem hy'
    have h1 := ih _ (hn ▸ hc'.trans hc) ((A.erase x).erase y) rfl
    have hx1 := sameCycle_mul_swap_of_not hs
    have h2 : (S (A.erase x)).SameCycle (a y) (c y) := by
      rw [h.erase hx]
      rcases hj with ⟨j1, j2⟩ | ⟨j1, j2⟩
      · exact (sameCycle_mul_swap hs j1).symm.trans (hx1.trans (sameCycle_mul_swap hs j2))
      · exact (sameCycle_mul_swap hs j2).symm.trans (hx1.symm.trans (sameCycle_mul_swap hs j1))
    rw [h.erase hy', numCycles_mul_swap_of_sameCycle _ (h.ne y) h2, h.erase hx] at h1
    have := numCycles_mul_swap_of_not_sameCycle _ hs
    omega

end MathlibExt.LinkDiagram
