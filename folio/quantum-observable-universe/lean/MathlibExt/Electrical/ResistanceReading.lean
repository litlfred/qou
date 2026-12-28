/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.ConstructiveStrataClassification

/-!
# Response and resistance of a network without coordinates

Over any commutative ring, with signed conductances allowed and no connectedness hypothesis:

* `BoundaryResponse`: the relation between potentials and net currents on a set of boundary
  vertices, when no current is lost elsewhere;
* `boundaryResponse_of_subset`: eliminating the vertices outside `S`, then those outside
  `S' ⊆ S`, gives the response on `S'`, with no pivot to invert. Hence the order of elimination
  does not matter (`eliminate_comm`);
* `drop_eq_of_lap_eq`: all potentials for the unit current from `a` to `b` have the same drop;
* `IsResistance`: the resistance between `a` and `b` as a relation, with `IsResistance.unique`;
* `isResistance_effResUnit`: when the grounded determinant is a unit, the matrix formula computes
  it, so the result does not depend on the ground vertex (`effResUnit_eq_effResUnit`).
-/

namespace MathlibExt.Electrical.ConstructiveStrata.RingNet

open Finset

variable {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]

/-- Potentials `f` and net currents `g` at the vertices of `S`, for a potential on the whole network
that loses no current outside `S`. -/
def BoundaryResponse (N : RingNet V R) (S : Set V) (f g : S → R) : Prop :=
  ∃ φ : V → R, (∀ s : S, φ s = f s ∧ N.lap φ s = g s) ∧ ∀ x ∉ S, N.lap φ x = 0

omit [DecidableEq V] in
/-- **Elimination in stages.** The response on `S' ⊆ S` is read from the response on `S` by asking
that no current is lost at the vertices of `S` outside `S'`. -/
theorem boundaryResponse_of_subset (N : RingNet V R) {S S' : Set V} (h : S' ⊆ S) (f g : S' → R) :
    N.BoundaryResponse S' f g ↔ ∃ F G : S → R, N.BoundaryResponse S F G ∧
      (∀ s : S', F ⟨s, h s.2⟩ = f s ∧ G ⟨s, h s.2⟩ = g s) ∧ ∀ x : S, (x : V) ∉ S' → G x = 0 := by
  constructor
  · rintro ⟨φ, h1, h2⟩
    exact ⟨fun s => φ s, fun s => N.lap φ s,
      ⟨φ, fun _ => ⟨rfl, rfl⟩, fun x hx => h2 x fun hx' => hx (h hx')⟩, h1, fun x hx => h2 x hx⟩
  · rintro ⟨F, G, ⟨φ, h1, h2⟩, h3, h4⟩
    refine ⟨φ, fun s => ⟨(h1 ⟨s, h s.2⟩).1.trans (h3 s).1, (h1 ⟨s, h s.2⟩).2.trans (h3 s).2⟩,
      fun x hx => ?_⟩
    by_cases hS : x ∈ S
    · exact (h1 ⟨x, hS⟩).2.trans (h4 ⟨x, hS⟩ hx)
    · exact h2 x hS

omit [DecidableEq V] in
/-- **The order of elimination does not matter.** Passing to `S'` through `S₁` or through `S₂`
gives the same relation. -/
theorem eliminate_comm (N : RingNet V R) {S₁ S₂ S' : Set V} (h₁ : S' ⊆ S₁) (h₂ : S' ⊆ S₂)
    (f g : S' → R) :
    (∃ F G : S₁ → R, N.BoundaryResponse S₁ F G ∧
      (∀ s : S', F ⟨s, h₁ s.2⟩ = f s ∧ G ⟨s, h₁ s.2⟩ = g s) ∧ ∀ x : S₁, (x : V) ∉ S' → G x = 0) ↔
    ∃ F G : S₂ → R, N.BoundaryResponse S₂ F G ∧
      (∀ s : S', F ⟨s, h₂ s.2⟩ = f s ∧ G ⟨s, h₂ s.2⟩ = g s) ∧ ∀ x : S₂, (x : V) ∉ S' → G x = 0 :=
  (N.boundaryResponse_of_subset h₁ f g).symm.trans (N.boundaryResponse_of_subset h₂ f g)

theorem sum_mul_unitSrcRing (ψ : V → R) (a b : V) :
    ∑ x, ψ x * unitSrcRing a b x = ψ a - ψ b := by
  simp [unitSrcRing, mul_sub, sum_sub_distrib]

/-- **The drop does not depend on the potential.** No unit, sign or connectedness is assumed. -/
theorem drop_eq_of_lap_eq (N : RingNet V R) {φ ψ : V → R} {a b : V}
    (hφ : N.lap φ = unitSrcRing a b) (hψ : N.lap ψ = unitSrcRing a b) : φ a - φ b = ψ a - ψ b := by
  rw [← sum_mul_unitSrcRing φ a b, ← sum_mul_unitSrcRing ψ a b]
  conv_lhs => rw [← hψ]
  rw [← hφ]
  exact N.green_symm ψ φ

/-- `r` is the resistance between `a` and `b`: some potential drives the unit current from `a` to
`b`, and its drop is `r`. -/
def IsResistance (N : RingNet V R) (a b : V) (r : R) : Prop :=
  ∃ φ : V → R, N.lap φ = unitSrcRing a b ∧ φ a - φ b = r

theorem IsResistance.unique {N : RingNet V R} {a b : V} {r r' : R} (h : N.IsResistance a b r)
    (h' : N.IsResistance a b r') : r = r' := by
  obtain ⟨φ, hφ, rfl⟩ := h
  obtain ⟨ψ, hψ, rfl⟩ := h'
  exact N.drop_eq_of_lap_eq hφ hψ

/-- **The grounded matrix computes the resistance** when its determinant is a unit. -/
theorem isResistance_effResUnit (N : RingNet V R) (r : V) (u : Rˣ)
    (hu : (u : R) = kirchhoffTreePoly N r) (a b : V) : N.IsResistance a b (effResUnit N r u a b) :=
  ⟨_, effResUnit_spec N r u hu a b⟩

/-- The value does not depend on the ground vertex. -/
theorem effResUnit_eq_effResUnit (N : RingNet V R) (r r' : V) (u u' : Rˣ)
    (hu : (u : R) = kirchhoffTreePoly N r) (hu' : (u' : R) = kirchhoffTreePoly N r') (a b : V) :
    effResUnit N r u a b = effResUnit N r' u' a b :=
  (N.isResistance_effResUnit r u hu a b).unique (N.isResistance_effResUnit r' u' hu' a b)

end MathlibExt.Electrical.ConstructiveStrata.RingNet
