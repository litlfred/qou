/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Module.LinearMap.Basic

/-!
# Root vectors, and the Casimir element of a rank 2 subsystem

`RootVectors Φ x t N`: elements `x α` of a ring, one for each root, with the relations of the root vectors of a semisimple Lie algebra
whose invariant form gives `x α` and `x (-α)` the product 1.

`RootVectors.commute_sum`: `x α x (-α)` commutes with `∑ x β x (-β)`, the sum over the roots of a subsystem. In the commutator of `x α` with
the sum, the term for `β` cancels against the term for `α + β`, because the form is invariant. What is left is `t α x α + x α t α`, and
its contributions from `α` and `-α` cancel.

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Theorem 2.2.
-/

set_option autoImplicit false

open Finset

namespace CasimirRoots

variable {V E : Type*} [AddCommGroup V] [DecidableEq V] [Ring E]

/-- **Root vectors in a ring.** `Φ` is a finite set of roots, closed under negation. The root vectors are `x α`, with `x α = 0` when `α` is
not a root, `t α` are the elements of the Cartan subalgebra dual to the roots, and `N α β` are the structure constants. The relation
`N α (-α - β) = -N α β` says that the invariant form gives `x α` and `x (-α)` the product 1. -/
structure RootVectors (Φ : Finset V) (x t : V → E) (N : V → V → E) : Prop where
  neg_mem : ∀ α ∈ Φ, -α ∈ Φ
  zero_notMem : (0 : V) ∉ Φ
  vanish : ∀ α ∉ Φ, x α = 0
  lie_neg : ∀ α ∈ Φ, x α * x (-α) - x (-α) * x α = t α
  lie : ∀ α ∈ Φ, ∀ β ∈ Φ, β ≠ -α → x α * x β - x β * x α = N α β * x (α + β)
  central : ∀ α β γ, Commute (N α β) (x γ)
  cyclic : ∀ α ∈ Φ, ∀ β ∈ Φ, α + β ∈ Φ → N α (-α - β) = -N α β
  cartan : ∀ α ∈ Φ, Commute (t α) (x α * x (-α))

/-- A finite set without fixed points of the negation has a half: one element of each pair `α`, `-α`. -/
theorem exists_half {V : Type*} [AddCommGroup V] [DecidableEq V] : ∀ Φ : Finset V, (∀ α ∈ Φ, -α ∈ Φ) → (∀ α ∈ Φ, -α ≠ α) →
    ∃ P ⊆ Φ, (∀ α ∈ Φ, α ∈ P ∨ -α ∈ P) ∧ ∀ α ∈ P, -α ∉ P := by
  refine fun Φ => Finset.strongInduction (p := fun Φ : Finset V => (∀ α ∈ Φ, -α ∈ Φ) → (∀ α ∈ Φ, -α ≠ α) →
    ∃ P ⊆ Φ, (∀ α ∈ Φ, α ∈ P ∨ -α ∈ P) ∧ ∀ α ∈ P, -α ∉ P) (fun Φ ih h1 h2 => ?_) Φ
  rcases Φ.eq_empty_or_nonempty with rfl | ⟨α, hα⟩
  · exact ⟨∅, subset_rfl, by simp, by simp⟩
  obtain ⟨P, a1, a2, a3⟩ := ih ((Φ.erase α).erase (-α)) ((erase_subset _ _).trans_ssubset (erase_ssubset hα)) (fun β hβ => by
    simp only [mem_erase] at hβ ⊢
    exact ⟨fun e => hβ.2.1 (neg_injective e), fun e => hβ.1 (by rw [← e, neg_neg]), h1 β hβ.2.2⟩) fun β hβ => h2 β (mem_of_mem_erase (mem_of_mem_erase hβ))
  have b1 : α ∉ P := fun h => by simpa using a1 h
  have b2 : -α ∉ P := fun h => by simpa using a1 h
  refine ⟨insert α P, insert_subset hα (a1.trans ((erase_subset _ _).trans (erase_subset _ _))), fun β hβ => ?_, fun β hβ h => ?_⟩
  · by_cases e1 : β = α
    · exact .inl (e1 ▸ mem_insert_self _ _)
    by_cases e2 : β = -α
    · exact .inr (by rw [e2, neg_neg]; exact mem_insert_self _ _)
    exact (a2 β (mem_erase.2 ⟨e2, mem_erase.2 ⟨e1, hβ⟩⟩)).imp (mem_insert_of_mem ·) (mem_insert_of_mem ·)
  · rcases mem_insert.1 hβ with rfl | hβ
    · exact (mem_insert.1 h).elim (h2 _ hα) b2
    · rcases mem_insert.1 h with e | h
      · exact b2 (by rw [← e, neg_neg]; exact hβ)
      · exact a3 β hβ h

variable {Φ : Finset V} {x t : V → E} {N : V → V → E} (h : RootVectors Φ x t N)
include h

omit [DecidableEq V] in
theorem RootVectors.t_neg {α : V} (hα : α ∈ Φ) : t (-α) = -t α := by
  rw [← h.lie_neg α hα, ← h.lie_neg _ (h.neg_mem α hα), neg_neg, neg_sub]

/-- The commutator of a root vector with the sum of `x β x (-β)` over a set of roots that contains `±α` and the `α`-strings of its
elements. -/
theorem RootVectors.comm_sum {Ψ : Finset V} (hΨ : Ψ ⊆ Φ) {α : V} (h1 : α ∈ Ψ) (h2 : -α ∈ Ψ)
    (h3 : ∀ β ∈ Ψ, α + β ∈ Φ → α + β ∈ Ψ) (h4 : ∀ β ∈ Ψ, β - α ∈ Φ → β - α ∈ Ψ) :
    x α * ∑ β ∈ Ψ, x β * x (-β) - (∑ β ∈ Ψ, x β * x (-β)) * x α = t α * x α + x α * t α := by
  have hα := hΨ h1
  have e1 : ∀ β ∈ Ψ, x α * (x β * x (-β)) - x β * x (-β) * x α =
      ((if β = -α then t α * x α else 0) + if α + β ∈ Φ then N α β * (x (α + β) * x (-β)) else 0) +
      ((if β = α then x α * t α else 0) - if β - α ∈ Φ then N α (β - α) * (x β * x (α - β)) else 0) := fun β hβ => by
    have a1 : (x α * x β - x β * x α) * x (-β) =
        (if β = -α then t α * x α else 0) + if α + β ∈ Φ then N α β * (x (α + β) * x (-β)) else 0 := by
      by_cases e : β = -α
      · rw [if_pos e, if_neg (by rw [e, add_neg_cancel]; exact h.zero_notMem), add_zero, e, h.lie_neg α hα, neg_neg]
      · rw [if_neg e, zero_add, h.lie α hα β (hΨ hβ) e, mul_assoc]
        split_ifs with e2
        · rfl
        · rw [h.vanish _ e2, zero_mul, mul_zero]
    have a2 : x β * (x α * x (-β) - x (-β) * x α) =
        (if β = α then x α * t α else 0) - if β - α ∈ Φ then N α (β - α) * (x β * x (α - β)) else 0 := by
      by_cases e : β = α
      · rw [if_pos e, if_neg (by rw [e, sub_self]; exact h.zero_notMem), sub_zero, e, h.lie_neg α hα]
      · rw [if_neg e, zero_sub, h.lie α hα (-β) (h.neg_mem β (hΨ hβ)) (fun e2 => e (neg_injective e2)), ← mul_assoc,
          ← (h.central α (-β) β).eq, mul_assoc, ← sub_eq_add_neg]
        split_ifs with e2
        · have := h.cyclic α hα (β - α) e2 (by rw [add_sub_cancel]; exact hΨ hβ)
          rw [show -α - (β - α) = -β by abel] at this
          rw [this, neg_mul]
        · rw [h.vanish (α - β) fun e3 => e2 (by simpa using h.neg_mem _ e3), mul_zero, mul_zero, neg_zero]
    rw [← a1, ← a2]; noncomm_ring
  rw [mul_sum, sum_mul, ← sum_sub_distrib, sum_congr rfl e1, sum_add_distrib, sum_add_distrib, sum_sub_distrib, sum_ite_eq', sum_ite_eq',
    if_pos h2, if_pos h1, ← sum_filter, ← sum_filter]
  have e2 : ∑ β ∈ Ψ with α + β ∈ Φ, N α β * (x (α + β) * x (-β)) = ∑ β ∈ Ψ with β - α ∈ Φ, N α (β - α) * (x β * x (α - β)) :=
    sum_bij' (fun β _ => α + β) (fun β _ => β - α)
      (fun β hβ => by
        rw [mem_filter] at hβ ⊢
        exact ⟨h3 β hβ.1 hβ.2, by rw [add_sub_cancel_left]; exact hΨ hβ.1⟩)
      (fun β hβ => by
        rw [mem_filter] at hβ ⊢
        exact ⟨h4 β hβ.1 hβ.2, by rw [add_sub_cancel]; exact hΨ hβ.1⟩)
      (fun β _ => add_sub_cancel_left _ _) (fun β _ => add_sub_cancel _ _)
      (fun β _ => by rw [add_sub_cancel_left, show α - (α + β) = -β by abel])
  rw [e2]; abel

/-- **The Casimir element of a root subsystem commutes with the Casimir element of each of its roots.** -/
theorem RootVectors.commute_sum {Ψ : Finset V} (hΨ : Ψ ⊆ Φ) {α : V} (h1 : α ∈ Ψ) (h2 : -α ∈ Ψ)
    (h3 : ∀ β ∈ Ψ, α + β ∈ Φ → α + β ∈ Ψ) (h4 : ∀ β ∈ Ψ, β - α ∈ Φ → β - α ∈ Ψ) :
    Commute (x α * x (-α)) (∑ β ∈ Ψ, x β * x (-β)) := by
  have e1 := h.comm_sum hΨ h1 h2 h3 h4
  have e2 := h.comm_sum hΨ h2 (by rwa [neg_neg]) (fun β hβ hs => by
    rw [neg_add_eq_sub] at hs ⊢; exact h4 β hβ hs) (fun β hβ hs => by
    rw [sub_neg_eq_add, add_comm] at hs ⊢; exact h3 β hβ hs)
  rw [h.t_neg (hΨ h1)] at e2
  have e3 := (h.cartan α (hΨ h1)).eq
  set C := ∑ β ∈ Ψ, x β * x (-β)
  refine sub_eq_zero.1 ?_
  calc x α * x (-α) * C - C * (x α * x (-α)) = x α * (x (-α) * C - C * x (-α)) + (x α * C - C * x α) * x (-α) := by noncomm_ring
    _ = t α * (x α * x (-α)) - x α * x (-α) * t α := by rw [e1, e2]; noncomm_ring
    _ = 0 := sub_eq_zero.2 e3

end CasimirRoots
