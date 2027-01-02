import QOU.Transcendental.MassTheory.RootHalfTurn.TranspTrans

/-!
# The transport and the names of the end points

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.BranchLoop`.

Archimedean step: T1 transp_cast
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open _root_.KZHolonomy

/-- The transport does not see a change of the names of the end points. -/
lemma transp_cast {A : Type} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ) {x y x' y' : confSet 3} (γ : Path x y) (h : x' = x)
    (h' : y' = y) : transp ρ κ c (γ.cast h h') = transp ρ κ c γ := by
  subst h; subst h'; rfl

end QOU.Mass.RootHalfTurn
