/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.LiftingDescent.TangentAlgebraSplitting
import QOU.LiftingDescent.TangentNoIntegral

/-!
# The proved part of `prop:jet-prolongation`

Bundles the splitting of the tangent algebra `T(S) = Sym_S(Ω[S⁄R])` and the absence of a nonzero
left integral on the coordinate algebra of the additive group in characteristic zero.

Not formalised here, cited in the block: `T(𝒪(G)) = 𝒪(TG)` is a Hopf algebra with `ℓ` and `r` Hopf
maps, and the passage from the vector group `Lie(G)` to `TG` in the no-integral clause.

## References
- [leitner2026] lifting-and-descent/jet-prolongation
-/

set_option autoImplicit false

namespace QOU.LiftingDescent

open Polynomial TensorProduct

/-- **`prop:jet-prolongation`, the proved part.** For commutative `S` over `R`, the structure map
`ℓ : S → T(S)` and the augmentation `r : T(S) → S` satisfy `r ∘ ℓ = id`, and `r` kills `Ω[S⁄R]`.
Over a domain `k` of characteristic zero, a left integral on `k[X]` with `X` primitive is zero. -/
-- Ref: [leitner2026] lifting-and-descent/jet-prolongation
theorem jet_prolongation_proved_part :
    (∀ (R S : Type*) [CommRing R] [CommRing S] [Algebra R S],
      (tangentRetract R S).comp (tangentSection R S) = AlgHom.id R S ∧
      ∀ ω : Ω[S⁄R], tangentRetract R S (SymmetricAlgebra.ι S (Ω[S⁄R]) ω) = 0) ∧
    ∀ (k : Type*) [CommRing k] [IsDomain k] [CharZero k] (lam : k[X] →ₗ[k] k),
      (∀ p, LinearMap.lTensor k[X] lam (addComul p) = (1 : k[X]) ⊗ₜ[k] lam p) → lam = 0 :=
  ⟨fun R S _ _ _ => ⟨tangentRetract_comp_tangentSection R S, tangentRetract_ι R S⟩,
    fun _ _ _ _ lam hint => additive_no_integral lam hint⟩

end QOU.LiftingDescent
