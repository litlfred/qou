import QOU.Transcendental.MassTheory.RootHalfTurn.MemGoodArrows

/-!
# `transp_perm`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance`,
where the overview is.

Archimedean step: T1 transp_perm
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- **Equivariance of the transport.** -/
lemma transp_perm (π : Equiv.Perm (Fin 3)) {x y : confSet 3} (γ : Path x y) :
    transp ρ κ c (γ.map (permC π).continuous) =
      (permU ρ π)⁻¹ * transp ρ κ c γ * permU ρ π := (mem_goodArrows ρ κ c π γ).1

end QOU.Mass.RootHalfTurn
