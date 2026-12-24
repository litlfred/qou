/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization
-/
import Mathlib.Algebra.BigOperators.Fin
import QOU.Nuclear.QuasiSpinSeniorityStaggering

/-!
# What pairing adds to the bond of a pair

On a level with room for `Ω` pairs, the pairing force `-G S₊ S₋` acts on the states of one pair, the functions on the
`Ω` slots, by `(H ψ) i = -G ∑ j, ψ j`: the pair in any slot can go to every slot. The term `j = i` is the energy of the pair
where it is, its own bond. The other terms move it. This file splits the two, over any commutative ring.

* `force_eq`: `H ψ = -G ψ + scatter ψ`, with `scatter` the sum over the other slots.
* `scatter_one_slot`: with one slot `scatter = 0`, so pairing adds nothing to the bond (`force_one_slot`).
* `force_even`: the even superposition over the slots has energy `-(Ω G)`, which is Racah's value
  (`pairingEnergy_one_pair`).
* `pairing_beyond_bond`: beyond the bond, the pairing energy of one pair is `-(Ω - 1) G`.
* `two_kinds_one_slot`: one proton pair and one neutron pair, each on a level with one slot, have together exactly their
  two bonds.

Whether the like-nucleon bond of a model is the energy `G` of such a pair is a premise about the model. It is not decided
here.
-/

namespace QOU.Nuclear.PairingBeyondTheBond

open Finset QOU.Nuclear.QuasiSpinSeniorityStaggering

variable {R : Type*} [CommRing R] {Ω : ℕ}

/-- The pairing force on the states of one pair: every slot goes to every slot with amplitude `-G`. -/
def force (G : R) (ψ : Fin Ω → R) : Fin Ω → R := fun _ => -G * ∑ j, ψ j

/-- The part of the pairing force that moves the pair to another slot. -/
def scatter (G : R) (ψ : Fin Ω → R) : Fin Ω → R := fun i => -G * ∑ j ∈ univ.erase i, ψ j

/-- The pairing force is the pair's own bond plus the part that moves it. -/
theorem force_eq (G : R) (ψ : Fin Ω → R) (i : Fin Ω) : force G ψ i = -G * ψ i + scatter G ψ i := by
  rw [force, scatter, ← mul_add, add_sum_erase _ _ (mem_univ i)]

/-- With one slot there is nowhere to move. -/
theorem scatter_one_slot (G : R) (ψ : Fin 1 → R) : scatter G ψ = 0 := by
  funext i
  have h : univ.erase i = (∅ : Finset (Fin 1)) := by
    ext j; simp [Subsingleton.elim j i]
  rw [scatter, h, sum_empty, mul_zero, Pi.zero_apply]

/-- With one slot the pairing force is the bond of the pair, on every state. -/
theorem force_one_slot (G : R) (ψ : Fin 1 → R) (i : Fin 1) : force G ψ i = -G * ψ i := by
  rw [force_eq, scatter_one_slot, Pi.zero_apply, add_zero]

/-- The even superposition over all slots has energy `-(Ω G)`. -/
theorem force_even (G : R) (i : Fin Ω) : force G (fun _ => 1) i = -((Ω : R) * G) * 1 := by
  simp only [force, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; ring

/-- Racah's energy of one pair at seniority zero is the same number. -/
theorem pairingEnergy_one_pair (G : R) : pairingEnergy G (Ω : R) 0 1 = -((Ω : R) * G) := by
  simp only [pairingEnergy]; push_cast; ring

/-- Beyond its own bond, one pair gains `-(Ω - 1) G`. -/
theorem pairing_beyond_bond (G : R) : pairingEnergy G (Ω : R) 0 1 - -G = -(((Ω : R) - 1) * G) := by
  rw [pairingEnergy_one_pair]; ring

/-- One proton pair and one neutron pair, each with one slot: the pairing energies are the two bonds. -/
theorem two_kinds_one_slot (Gp Gn : R) :
    pairingEnergy Gp (1 : R) 0 1 + pairingEnergy Gn (1 : R) 0 1 = -Gp + -Gn := by
  simp only [pairingEnergy]; push_cast; ring

end QOU.Nuclear.PairingBeyondTheBond
