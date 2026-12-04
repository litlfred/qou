/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.SetTheory.Cardinal.Finite


/-!
# Each bond vertex merges at most two strand cycles

Pure finite-permutation combinatorics (Mathlib only, no `ℝ`, no empirical input).
Companion to `QOU.Nuclear.StrandRoutingMergeCount`, bean `qou-brng`.

`cycleCount σ` is the number of orbits of `σ` (strand cycles, fixed points included), so the
merge count of a routing is `n − cycleCount σ`.

* `cycleCount_le_swap_mul_add_one`: multiplying by one transposition lowers the number of cycles
  by at most one. Proof: every cycle of `swap a b * σ` lies inside the cycle relation of `σ` with
  the classes of `a` and `b` joined (`sameCycle_swap_mul_le`), and joining two classes removes at
  most one class (`card_le_card_join_add_one`).
* `cycleCount_le_vertex_mul_add_two`: a bond vertex `V(s)`, acting on strands as `(a b)(b c)`,
  lowers it by at most two.
* `card_le_cycleCount_word_add`: a word of `L` vertices has at least `n − 2L` cycles, i.e. it
  merges at most `2L` times. With the parity result this is why the measured bond words at
  length `L` reach at most `2L` merges, in even steps.

This is the Cayley-distance subadditivity step for one transposition (Cayley 1849), proved
here because Mathlib has no lemma for how a transposition changes the cycle count.
-/

set_option autoImplicit false

namespace QOU.Nuclear.StrandRoutingVertexBound

open Equiv Equiv.Perm

variable {α : Type*}

/-- Number of strand cycles of a routing, fixed points included. -/
noncomputable def cycleCount (σ : Perm α) : ℕ := Nat.card (Quotient (SameCycle.setoid σ))

/-- `σ`'s cycle relation with the classes of `a` and `b` joined. -/
def joinRel (σ : Perm α) (a b : α) (x y : α) : Prop :=
  SameCycle σ x y ∨ (SameCycle σ x a ∧ SameCycle σ y b) ∨ (SameCycle σ x b ∧ SameCycle σ y a)

theorem joinRel_equiv (σ : Perm α) (a b : α) : Equivalence (joinRel σ a b) where
  refl x := Or.inl (SameCycle.refl σ x)
  symm := by
    rintro x y (h | ⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact Or.inl h.symm
    · exact Or.inr (Or.inr ⟨h2, h1⟩)
    · exact Or.inr (Or.inl ⟨h2, h1⟩)
  trans := by
    rintro x y z (h | ⟨h1, h2⟩ | ⟨h1, h2⟩) (k | ⟨k1, k2⟩ | ⟨k1, k2⟩)
    · exact Or.inl (h.trans k)
    · exact Or.inr (Or.inl ⟨h.trans k1, k2⟩)
    · exact Or.inr (Or.inr ⟨h.trans k1, k2⟩)
    · exact Or.inr (Or.inl ⟨h1, k.symm.trans h2⟩)
    · exact Or.inl (h1.trans (k1.symm.trans (h2.trans k2.symm)))
    · exact Or.inl (h1.trans k2.symm)
    · exact Or.inr (Or.inr ⟨h1, k.symm.trans h2⟩)
    · exact Or.inl (h1.trans k2.symm)
    · exact Or.inl (h1.trans (k1.symm.trans (h2.trans k2.symm)))

/-- The joined relation as a setoid. -/
def joinSetoid (σ : Perm α) (a b : α) : Setoid α := ⟨joinRel σ a b, joinRel_equiv σ a b⟩

/-- One step of `swap a b * σ` stays inside the joined relation. -/
theorem joinRel_apply [DecidableEq α] (σ : Perm α) (a b x : α) : joinRel σ a b x ((swap a b * σ) x) := by
  rw [Perm.mul_apply]
  by_cases ha : σ x = a
  · rw [ha, swap_apply_left]
    exact Or.inr (Or.inl ⟨by rw [← ha]; exact (SameCycle.refl σ x).apply_right, SameCycle.refl σ b⟩)
  by_cases hb : σ x = b
  · rw [hb, swap_apply_right]
    exact Or.inr (Or.inr ⟨by rw [← hb]; exact (SameCycle.refl σ x).apply_right, SameCycle.refl σ a⟩)
  rw [swap_apply_of_ne_of_ne ha hb]
  exact Or.inl (SameCycle.refl σ x).apply_right

/-- Cycles of `swap a b * σ` lie inside the joined relation. -/
theorem sameCycle_swap_mul_le [DecidableEq α] [Finite α] (σ : Perm α) (a b : α) {x y : α}
    (h : SameCycle (swap a b * σ) x y) : joinRel σ a b x y := by
  obtain ⟨n, rfl⟩ := h.exists_nat_pow_eq
  clear h
  induction n with
  | zero => exact (joinRel_equiv σ a b).refl x
  | succ n ih =>
    rw [pow_succ', Perm.mul_apply]
    exact (joinRel_equiv σ a b).trans ih (joinRel_apply σ a b _)

/-- Joining two classes removes at most one class. -/
theorem card_le_card_join_add_one [Finite α] (σ : Perm α) (a b : α) :
    cycleCount σ ≤ Nat.card (Quotient (joinSetoid σ a b)) + 1 := by
  classical
  let f : Quotient (SameCycle.setoid σ) → Option (Quotient (joinSetoid σ a b)) := fun q =>
    if q = Quotient.mk _ b then none
    else some (Quotient.map' id (fun x y hxy => Or.inl hxy) q)
  have hf : Function.Injective f := by
    intro q₁ q₂ hq
    induction q₁ using Quotient.inductionOn with | h x => ?_
    induction q₂ using Quotient.inductionOn with | h y => ?_
    simp only [f] at hq
    split_ifs at hq with h1 h2 h2
    · rw [h1, h2]
    · rw [Quotient.map'_mk'', Quotient.map'_mk'', Option.some.injEq, Quotient.eq] at hq
      have hx : ¬ SameCycle σ x b := fun h => h1 (Quotient.sound h)
      have hy : ¬ SameCycle σ y b := fun h => h2 (Quotient.sound h)
      rcases hq with h | ⟨_, h⟩ | ⟨h, _⟩
      · exact Quotient.sound h
      · exact absurd h hy
      · exact absurd h hx
  have := Nat.card_le_card_of_injective f hf
  rw [Finite.card_option] at this
  exact this

/-- **One transposition merges at most one pair of cycles.** -/
theorem cycleCount_le_swap_mul_add_one [DecidableEq α] [Finite α] (σ : Perm α) (a b : α) :
    cycleCount σ ≤ cycleCount (swap a b * σ) + 1 := by
  refine (card_le_card_join_add_one σ a b).trans (Nat.add_le_add_right ?_ 1)
  exact Nat.card_le_card_of_surjective
    (Quotient.map' id (fun x y hxy => sameCycle_swap_mul_le σ a b hxy))
    (fun q => Quotient.inductionOn q (fun x => ⟨Quotient.mk _ x, rfl⟩))

/-- The identity routing has one cycle per strand. -/
theorem cycleCount_one [Finite α] : cycleCount (1 : Perm α) = Nat.card α := by
  refine (Nat.card_eq_of_bijective (Quotient.mk (SameCycle.setoid 1)) ⟨?_, Quotient.mk_surjective⟩).symm
  intro x y h
  exact sameCycle_one.mp (Quotient.exact h)

/-- **Each bond vertex `(a b)(b c)` merges at most two cycles.** -/
theorem cycleCount_le_vertex_mul_add_two [DecidableEq α] [Finite α] (σ : Perm α) (a b c : α) :
    cycleCount σ ≤ cycleCount (swap a b * swap b c * σ) + 2 := by
  have h1 := cycleCount_le_swap_mul_add_one σ b c
  have h2 := cycleCount_le_swap_mul_add_one (swap b c * σ) a b
  rw [← mul_assoc] at h2
  omega

/-- **Vertex-word bound.** A word of `L` vertices `(aᵢ bᵢ)(bᵢ cᵢ)` leaves at least `n − 2L`
strand cycles, so it merges at most `2L` times. -/
theorem card_le_cycleCount_word_add [DecidableEq α] [Finite α] (w : List (α × α × α)) :
    Nat.card α ≤ cycleCount (w.map (fun v => swap v.1 v.2.1 * swap v.2.1 v.2.2)).prod
      + 2 * w.length := by
  induction w with
  | nil => simp [cycleCount_one]
  | cons v w ih =>
    simp only [List.map_cons, List.prod_cons, List.length_cons]
    have := cycleCount_le_vertex_mul_add_two
      (w.map (fun v => swap v.1 v.2.1 * swap v.2.1 v.2.2)).prod v.1 v.2.1 v.2.2
    omega

end QOU.Nuclear.StrandRoutingVertexBound
