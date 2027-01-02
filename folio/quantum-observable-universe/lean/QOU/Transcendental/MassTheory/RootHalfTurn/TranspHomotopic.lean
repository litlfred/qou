import QOU.Transcendental.MassTheory.RootHalfTurn.TranspTrans

/-!
# `transp_homotopic`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Monodromy`,
where the overview is.

Archimedean step: T1 transp_homotopic
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- Homotopic paths have the same transport. -/
lemma transp_homotopic {x y : confSet 3} {γ δ : Path x y} (h : γ.Homotopic δ) :
    transp ρ κ c γ = transp ρ κ c δ := by
  unfold transp; rw [LocalCocycle.transport_eq_of_homotopic _ h]

end QOU.Mass.RootHalfTurn
