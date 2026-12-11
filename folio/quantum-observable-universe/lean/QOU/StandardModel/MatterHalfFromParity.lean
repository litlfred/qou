/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic

/-!
# Why matter is one half of `Λ(V ⊕ W*)`

Bean `qou-qvpl`, input 1 of `QuarkHyperchargeFromDeterminant.HyperchargeInputs` ("matter is
`Λ^even(V ⊕ W*)`"). Preregistration: `docs/audits/2026-12-05-matter-half-from-parity.md`.

## Setting

`F = V ⊕ W*` has five lines with charges `y : Fin 5 → K`. A basis state of `Λ F` is a subset
`S ⊆ Fin 5` with charge `y_S = ∑_{i ∈ S} y i`. The axiom data trivialise `Λ⁵ F`
(`Λ²V ≅ 𝟙`, `Λ³W ≅ 𝟙`), and a charge preserving that trivialisation has `∑ y i = 0`.

## Results

1. `charge_compl` (P1): with `∑ y = 0`, `y_{Sᶜ} = −y_S`. The complement `S ↦ Sᶜ` is the Hodge
   star `Λᵏ F ≅ (Λ⁵⁻ᵏ F)* ⊗ Λ⁵ F` on basis states, so it negates the whole weight: it is the
   antiparticle map (Route A, owner ruling 2026-12-05: the dual flips `T₃`, `B`, `Y` together).
   `compl_mem_even_iff` and `even_eq_map_compl_odd`: it swaps the halves.
2. `odd_charges_eq_even_charges_neg` (P2): the charge multiset of `Λ^odd` at `y` is the charge
   multiset of `Λ^even` at `−y`. So "the odd half is matter" is "the even half is matter" with
   the sign of every charge reversed, which is the sign convention N41 (`Q_e = −1`). Which half
   is matter is not an input once N41 is fixed.
3. `pairMove_parity`, `reachable_iff_same_parity` (P3): a pair move `S ↦ S ∆ P` with `|P| = 2`
   (one fermion bilinear: create or annihilate two lines, or move one line to another) keeps
   `|S| mod 2`, and connects any two states of the same parity. So pair moves split `Λ F` into
   exactly two blocks, the halves. This is the combinatorial shadow of `Λ F` splitting into
   two irreducible `Spin(10)` modules.
4. `selfConjugateFree_blocks` (P4): of the four unions of blocks, exactly the two halves are
   nonempty and contain no state together with its antiparticle.
5. `even_closed_disjoint_union`, `odd_not_closed`: the even half contains the vacuum `∅` (`Λ⁰ = 𝟙`)
   and is closed under the product of `Λ`; the odd half is not. So the even half is the one
   that is a subalgebra, which is the reason for the convention, not a physical input.

## What stays open

Input 1 reduces to: *the states of one generation form the fermionic Fock space `Λ(V ⊕ W*)`,
and interactions act by fermion bilinears.* Baez–Huerta (arXiv:0904.1556), Furey
(arXiv:1603.04078), Stoica (arXiv:1702.04336), Gresnigt (arXiv:1803.02202) and
Todorov–Dubois-Violette (arXiv:2010.15621) all take this Fock space as given. Its categorical
candidate is the braided exterior algebra of `V ⊕ W*` (Berenstein–Zwicknagl,
arXiv:math/0504155), which needs the antisymmetric eigenvalue on all of `F ⊗ F`; the axioms do
not yet force that (`docs/audits/2026-11-27-deriving-exterior-antisymmetry.md`).

No measured values. Generic commutative ring `K`.
-/

namespace QOU.StandardModel.MatterHalfFromParity

open Finset

/-- The even subsets of `Fin 5`: the basis of `Λ^even F`. -/
def evenSubsets : Finset (Finset (Fin 5)) := univ.filter (fun S => S.card % 2 = 0)

/-- The odd subsets of `Fin 5`: the basis of `Λ^odd F`. -/
def oddSubsets : Finset (Finset (Fin 5)) := univ.filter (fun S => S.card % 2 = 1)

theorem card_evenSubsets : evenSubsets.card = 16 := by decide

theorem card_oddSubsets : oddSubsets.card = 16 := by decide

/-- The complement swaps the halves. -/
theorem compl_mem_even_iff (S : Finset (Fin 5)) : S ∈ oddSubsets ↔ Sᶜ ∈ evenSubsets := by
  revert S; decide

/-- The even half is the image of the odd half under the complement. -/
theorem even_eq_map_compl_odd :
    oddSubsets.map ⟨compl, compl_injective⟩ = evenSubsets := by decide

variable {K : Type*} [CommRing K]

/-- The charge of the basis state `e_S`. -/
def stateCharge (y : Fin 5 → K) (S : Finset (Fin 5)) : K := ∑ i ∈ S, y i

theorem stateCharge_add_compl (y : Fin 5 → K) (S : Finset (Fin 5)) :
    stateCharge y S + stateCharge y Sᶜ = ∑ i, y i := by
  simp [stateCharge, Finset.sum_add_sum_compl]

theorem stateCharge_neg (y : Fin 5 → K) (S : Finset (Fin 5)) :
    stateCharge (-y) S = -stateCharge y S := by
  simp [stateCharge, Finset.sum_neg_distrib]

/-- **P1. The complement is the antiparticle map:** it negates every charge. -/
theorem charge_compl {y : Fin 5 → K} (h : ∑ i, y i = 0) (S : Finset (Fin 5)) :
    stateCharge y Sᶜ = -stateCharge y S := by
  have := stateCharge_add_compl y S
  linear_combination this + h

/-- **P2. Which half is matter is the sign convention:** the charges of `Λ^odd` at `y` are the
charges of `Λ^even` at `−y`, as multisets. -/
theorem odd_charges_eq_even_charges_neg {y : Fin 5 → K} (h : ∑ i, y i = 0) :
    oddSubsets.val.map (stateCharge y) = evenSubsets.val.map (stateCharge (-y)) := by
  rw [← even_eq_map_compl_odd, Finset.map_val, Multiset.map_map]
  apply Multiset.map_congr rfl
  intro S _
  simp only [Function.comp, Function.Embedding.coeFn_mk]
  rw [stateCharge_neg, charge_compl h, neg_neg]

/-- One fermion bilinear: change the state by a two-element set. -/
def pairMove (S T : Finset (Fin 5)) : Prop := ∃ P : Finset (Fin 5), P.card = 2 ∧ T = symmDiff S P

theorem symmDiff_pair_parity :
    ∀ S P : Finset (Fin 5), P.card = 2 → (symmDiff S P).card % 2 = S.card % 2 := by decide

/-- **P3a. A pair move keeps fermion parity.** -/
theorem pairMove_parity {S T : Finset (Fin 5)} (h : pairMove S T) : T.card % 2 = S.card % 2 := by
  obtain ⟨P, hP, rfl⟩ := h
  exact symmDiff_pair_parity S P hP

/-- Every even set is the symmetric difference of two sets of size `0` or `2`. -/
theorem even_eq_symmDiff_two_pairs :
    ∀ D : Finset (Fin 5), D.card % 2 = 0 →
      ∃ P₁ ∈ (univ : Finset (Finset (Fin 5))).filter (fun P => P.card = 0 ∨ P.card = 2),
      ∃ P₂ ∈ (univ : Finset (Finset (Fin 5))).filter (fun P => P.card = 0 ∨ P.card = 2),
        D = symmDiff P₁ P₂ := by decide

theorem symmDiff_card_parity :
    ∀ S T : Finset (Fin 5), (symmDiff S T).card % 2 = 0 ↔ S.card % 2 = T.card % 2 := by decide

/-- A step by a set of size `0` or `2` is reachable by pair moves. -/
theorem reach_step {S P : Finset (Fin 5)} (hP : P.card = 0 ∨ P.card = 2) :
    Relation.ReflTransGen pairMove S (symmDiff S P) := by
  rcases hP with h0 | h2
  · rw [Finset.card_eq_zero.mp h0, ← Finset.bot_eq_empty, symmDiff_bot]
  · exact Relation.ReflTransGen.single ⟨P, h2, rfl⟩

/-- **P3. Pair moves have exactly two blocks, the two halves.** -/
theorem reachable_iff_same_parity (S T : Finset (Fin 5)) :
    Relation.ReflTransGen pairMove S T ↔ S.card % 2 = T.card % 2 := by
  constructor
  · intro h
    induction h with
    | refl => rfl
    | tail _ hst ih => rw [ih, pairMove_parity hst]
  · intro h
    obtain ⟨P₁, h₁, P₂, h₂, hD⟩ :=
      even_eq_symmDiff_two_pairs (symmDiff S T) ((symmDiff_card_parity S T).mpr h)
    have hT : T = symmDiff (symmDiff S P₁) P₂ := by
      rw [symmDiff_assoc, ← hD, symmDiff_symmDiff_cancel_left]
    rw [hT]
    exact (reach_step (Finset.mem_filter.mp h₁).2).trans (reach_step (Finset.mem_filter.mp h₂).2)

/-- A set of states contains no state together with its antiparticle. -/
def SelfConjugateFree (M : Finset (Finset (Fin 5))) : Prop := ∀ S ∈ M, Sᶜ ∉ M

instance (M : Finset (Finset (Fin 5))) : Decidable (SelfConjugateFree M) := by
  unfold SelfConjugateFree; infer_instance

/-- **P4.** Of the four unions of the two blocks, exactly the two halves are nonempty and
self-conjugate-free. -/
theorem selfConjugateFree_blocks :
    ∀ M ∈ ({∅, evenSubsets, oddSubsets, univ} : Finset (Finset (Finset (Fin 5)))),
      (M.Nonempty ∧ SelfConjugateFree M) ↔ (M = evenSubsets ∨ M = oddSubsets) := by
  intro M hM
  simp only [Finset.mem_insert, Finset.mem_singleton] at hM
  rcases hM with rfl | rfl | rfl | rfl
  · refine ⟨fun h => absurd h.1 (by simp), fun h => ?_⟩
    rcases h with h | h <;> exact absurd (congrArg Finset.card h) (by decide)
  · exact ⟨fun _ => Or.inl rfl, fun _ => ⟨⟨∅, by decide⟩, by decide⟩⟩
  · exact ⟨fun _ => Or.inr rfl, fun _ => ⟨⟨{0}, by decide⟩, by decide⟩⟩
  · refine ⟨fun h => absurd (h.2 ∅ (Finset.mem_univ _)) (by simp), fun h => ?_⟩
    rcases h with h | h <;> exact absurd (congrArg Finset.card h) (by decide)

/-- The even half contains the vacuum `Λ⁰ = 𝟙`. -/
theorem vacuum_mem_even : (∅ : Finset (Fin 5)) ∈ evenSubsets := by decide

/-- The even half is closed under the product of `Λ` (a nonzero wedge `e_S ∧ e_T` needs `S`, `T`
disjoint and gives `±e_{S ∪ T}`). -/
theorem even_closed_disjoint_union :
    ∀ S ∈ evenSubsets, ∀ T ∈ evenSubsets, Disjoint S T → S ∪ T ∈ evenSubsets := by decide

/-- The odd half is not: `e₀ ∧ e₁` is even. -/
theorem odd_not_closed :
    ¬ ∀ S ∈ oddSubsets, ∀ T ∈ oddSubsets, Disjoint S T → S ∪ T ∈ oddSubsets := by
  intro h
  exact absurd (h {0} (by decide) {1} (by decide) (by decide)) (by decide)

end QOU.StandardModel.MatterHalfFromParity
