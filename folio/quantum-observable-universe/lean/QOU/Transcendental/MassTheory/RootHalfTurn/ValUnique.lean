import QOU.Transcendental.MassTheory.RootHalfTurn.ExistsVal

/-!
# `val_unique`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Representation`,
where the overview is.

Archimedean step: T3 val_unique
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- Homotopic loops have the same monodromy. -/
lemma val_unique {z : Base} {x : confSet 3} {γ γ' : Path z z} (h : γ.Homotopic γ') {u u' : Aˣ}
    (hu : Val ρ κ c x γ u) (hu' : Val ρ κ c x γ' u') : u = u' := by
  obtain ⟨π, Γ, hΓ, rfl⟩ := hu
  obtain ⟨π', Γ', hΓ', rfl⟩ := hu'
  obtain ⟨e, he⟩ := lift_homotopic h Γ Γ' hΓ hΓ'
  obtain rfl := permC_injective x e
  rw [transp_homotopic ρ κ c he]
  rfl

end QOU.Mass.RootHalfTurn
