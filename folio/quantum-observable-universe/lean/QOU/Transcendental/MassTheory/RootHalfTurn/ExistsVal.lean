import QOU.Transcendental.MassTheory.RootHalfTurn.PermCInjective

/-!
# `exists_val`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Representation`,
where the overview is.

Archimedean step: T3 exists_val
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- Every loop has a monodromy. -/
lemma exists_val {z : Base} {x : confSet 3} (hx : IsRoots x z) (γ : Path z z) :
    ∃ u, Val ρ κ c x γ u := by
  obtain ⟨y, Γ, h⟩ := exists_lift γ hx
  have h1 := h 1
  rw [Γ.target, γ.target] at h1
  obtain ⟨π, rfl⟩ := exists_perm hx h1
  exact ⟨_, π, Γ, h, rfl⟩

end QOU.Mass.RootHalfTurn
