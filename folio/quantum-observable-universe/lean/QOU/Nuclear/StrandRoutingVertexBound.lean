/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.GroupTheory.Perm.Cycle.Basic
import Mathlib.GroupTheory.Perm.Cycle.Type
import QOU.Nuclear.StrandRoutingMergeCount
import Mathlib.SetTheory.Cardinal.Finite

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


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

* `cycleCount_eq`, `merges_add_cycleCount`: `cycleCount σ = #(nontrivial cycles) + #(fixed
  strands)`, so `n − cycleCount σ` is exactly `StrandRoutingMergeCount.merges σ`, and
  `merges_word_le` states the `2L` bound for that `merges`.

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
    · replace hq := Quotient.exact (Option.some.inj hq :
        (Quotient.mk _ x : Quotient (joinSetoid σ a b)) = Quotient.mk _ y)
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

/-! ## Link to the cycle-type merge count -/

section Link

variable [Fintype α] [DecidableEq α]

/-- Orbit label: a fixed strand labels itself, a moved strand labels its cycle factor. -/
def orbitLabel (σ : Perm α) (x : α) : α ⊕ Perm α :=
  if x ∈ σ.support then Sum.inr (σ.cycleOf x) else Sum.inl x

theorem orbitLabel_eq_iff (σ : Perm α) (x y : α) :
    orbitLabel σ x = orbitLabel σ y ↔ SameCycle σ x y := by
  unfold orbitLabel
  constructor
  · intro h
    split_ifs at h with hx hy hy
    · have hy' : y ∈ (σ.cycleOf y).support := mem_support_cycleOf_iff.mpr ⟨SameCycle.refl σ y, hy⟩
      rw [← Sum.inr.inj h] at hy'
      exact (mem_support_cycleOf_iff.mp hy').1
    all_goals first | (cases h; done) | (cases h; exact SameCycle.refl σ _)
  · intro h
    have hiff : x ∈ σ.support ↔ y ∈ σ.support := by
      simp only [mem_support]; exact not_congr h.apply_eq_self_iff
    by_cases hx : x ∈ σ.support
    · rw [if_pos hx, if_pos (hiff.mp hx), h.cycleOf_eq]
    · rw [if_neg hx, if_neg (fun hy => hx (hiff.mpr hy))]
      have : σ x = x := by simpa [mem_support] using hx
      rw [h.eq_of_left this]

theorem image_orbitLabel (σ : Perm α) :
    Finset.univ.image (orbitLabel σ) =
      σ.supportᶜ.map Function.Embedding.inl ∪ σ.cycleFactorsFinset.map Function.Embedding.inr := by
  ext z
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_union, Finset.mem_map,
    Finset.mem_compl, Function.Embedding.inl_apply, Function.Embedding.inr_apply]
  constructor
  · rintro ⟨x, rfl⟩
    unfold orbitLabel
    split_ifs with hx
    · exact Or.inr ⟨_, cycleOf_mem_cycleFactorsFinset_iff.mpr hx, rfl⟩
    · exact Or.inl ⟨x, hx, rfl⟩
  · rintro (⟨x, hx, rfl⟩ | ⟨c, hc, rfl⟩)
    · exact ⟨x, by unfold orbitLabel; rw [if_neg hx]⟩
    · have hcyc := (mem_cycleFactorsFinset_iff.mp hc)
      obtain ⟨a, ha⟩ : ∃ a, a ∈ c.support := by
        by_contra hne
        push_neg at hne
        exact hcyc.1.ne_one (support_eq_empty_iff.mp (Finset.eq_empty_of_forall_notMem hne))
      have hσa : a ∈ σ.support := by
        rw [mem_support, ← hcyc.2 a ha]; exact mem_support.mp ha
      refine ⟨a, ?_⟩
      unfold orbitLabel
      rw [if_pos hσa, ← cycle_is_cycleOf ha hc]

/-- **Orbit count = cycle-type count.** `cycleCount σ = #(nontrivial cycles) + #(fixed strands)`,
so `n − cycleCount σ` is the `merges` of `StrandRoutingMergeCount`. -/
theorem cycleCount_eq (σ : Perm α) :
    cycleCount σ = σ.cycleType.card + (Fintype.card α - σ.support.card) := by
  have hbij : Function.Bijective (fun q : Quotient (SameCycle.setoid σ) =>
      (⟨Quotient.lift (orbitLabel σ) (fun x y h => (orbitLabel_eq_iff σ x y).mpr h) q,
        Quotient.inductionOn q (fun x => Finset.mem_image_of_mem _ (Finset.mem_univ x))⟩ :
        Finset.univ.image (orbitLabel σ))) := by
    constructor
    · intro q₁ q₂ h
      induction q₁ using Quotient.inductionOn with | h x => ?_
      induction q₂ using Quotient.inductionOn with | h y => ?_
      exact Quotient.sound ((orbitLabel_eq_iff σ x y).mp (Subtype.ext_iff.mp h))
    · rintro ⟨z, hz⟩
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hz
      exact ⟨Quotient.mk _ x, rfl⟩
  unfold cycleCount
  rw [Nat.card_eq_of_bijective _ hbij, Nat.card_eq_fintype_card, Fintype.card_coe,
    image_orbitLabel, Finset.card_union_of_disjoint, Finset.card_map, Finset.card_map,
    Finset.card_compl, cycleType_def, Multiset.card_map, add_comm]
  · rfl
  · rw [Finset.disjoint_left]
    intro z hz1 hz2
    obtain ⟨x, _, rfl⟩ := Finset.mem_map.mp hz1
    obtain ⟨c, _, hc⟩ := Finset.mem_map.mp hz2
    cases hc


/-- `merges σ + cycleCount σ = n`: the orbit count here and the `cycleType` count of
`StrandRoutingMergeCount` describe the same merges. -/
theorem merges_add_cycleCount (σ : Perm α) :
    StrandRoutingMergeCount.merges σ + cycleCount σ = Fintype.card α := by
  rw [cycleCount_eq]
  unfold StrandRoutingMergeCount.merges
  have := StrandRoutingMergeCount.two_mul_card_cycleType_le σ
  have := Finset.card_le_univ σ.support
  omega

/-- **A bond word of `L` vertices merges at most `2L` times.** -/
theorem merges_word_le (w : List (α × α × α)) :
    StrandRoutingMergeCount.merges (w.map (fun v => swap v.1 v.2.1 * swap v.2.1 v.2.2)).prod
      ≤ 2 * w.length := by
  have h1 := card_le_cycleCount_word_add w
  have h2 := merges_add_cycleCount (w.map (fun v => swap v.1 v.2.1 * swap v.2.1 v.2.2)).prod
  rw [Nat.card_eq_fintype_card] at h1
  omega

end Link

end QOU.Nuclear.StrandRoutingVertexBound
