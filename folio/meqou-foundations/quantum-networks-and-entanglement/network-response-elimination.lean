/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.ResistanceReading

/-!
# Elimination in any order (`prop:network-response-elimination`)

The three items of the block as one theorem, over any commutative ring and with signed
conductances allowed.

-- Ref: [baez-fong2018] J. C. Baez, B. Fong, A compositional framework for passive linear networks.
-/

namespace QOU.QuantumNetworks

open MathlibExt.Electrical.ConstructiveStrata

theorem network_response_elimination {V R : Type*} [Fintype V] [DecidableEq V] [CommRing R]
    (N : RingNet V R) :
    -- 1. The response on `S'` is read from the response on any larger `S`, so routes agree.
    ((∀ {S S' : Set V} (h : S' ⊆ S) (f g : S' → R),
        N.BoundaryResponse S' f g ↔ ∃ F G : S → R, N.BoundaryResponse S F G ∧
          (∀ s : S', F ⟨s, h s.2⟩ = f s ∧ G ⟨s, h s.2⟩ = g s) ∧
            ∀ x : S, (x : V) ∉ S' → G x = 0) ∧
      ∀ {S₁ S₂ S' : Set V} (h₁ : S' ⊆ S₁) (h₂ : S' ⊆ S₂) (f g : S' → R),
        (∃ F G : S₁ → R, N.BoundaryResponse S₁ F G ∧
          (∀ s : S', F ⟨s, h₁ s.2⟩ = f s ∧ G ⟨s, h₁ s.2⟩ = g s) ∧
            ∀ x : S₁, (x : V) ∉ S' → G x = 0) ↔
        ∃ F G : S₂ → R, N.BoundaryResponse S₂ F G ∧
          (∀ s : S', F ⟨s, h₂ s.2⟩ = f s ∧ G ⟨s, h₂ s.2⟩ = g s) ∧
            ∀ x : S₂, (x : V) ∉ S' → G x = 0) ∧
    -- 2. The grounded matrix computes the resistance when its determinant is a unit.
    (∀ (r : V) (u : Rˣ), (u : R) = kirchhoffTreePoly N r → ∀ a b : V,
      N.IsResistance a b (effResUnit N r u a b)) ∧
    -- 3. The ground vertex does not matter.
    ∀ (r r' : V) (u u' : Rˣ), (u : R) = kirchhoffTreePoly N r →
      (u' : R) = kirchhoffTreePoly N r' → ∀ a b : V,
        effResUnit N r u a b = effResUnit N r' u' a b :=
  ⟨⟨fun h f g => N.boundaryResponse_of_subset h f g,
      fun h₁ h₂ f g => N.eliminate_comm h₁ h₂ f g⟩,
    fun r u hu a b => N.isResistance_effResUnit r u hu a b,
    fun r r' u u' hu hu' a b => N.effResUnit_eq_effResUnit r r' u u' hu hu' a b⟩

end QOU.QuantumNetworks
