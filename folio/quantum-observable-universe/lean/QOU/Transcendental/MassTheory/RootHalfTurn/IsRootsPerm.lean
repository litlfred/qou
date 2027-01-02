import QOU.Transcendental.MassTheory.RootHalfTurn.ValUnique

/-!
# `isRoots_perm`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Representation`,
where the overview is.

Archimedean step: T3 isRoots_perm
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- A relabelled list of the roots is a list of the roots. -/
lemma isRoots_perm {x : confSet 3} {z : ℂ} (h : IsRoots x z) (π : Equiv.Perm (Fin 3)) :
    IsRoots (permC π x) z := eq_prod_of_roots (permC π x).2 fun i => h.root (π i)

end QOU.Mass.RootHalfTurn
