import QOU.Transcendental.MassTheory.RootHalfTurn.IsRootsPerm

/-!
# `val_trans`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Representation`,
where the overview is.

Archimedean step: T3 val_trans
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- The monodromy of a composite is the product. -/
lemma val_trans {z : Base} {x : confSet 3} {γ γ' : Path z z} {u u' : Aˣ}
    (hu : Val ρ κ c x γ u) (hu' : Val ρ κ c x γ' u') : Val ρ κ c x (γ.trans γ') (u' * u) := by
  obtain ⟨π, Γ, hΓ, rfl⟩ := hu
  obtain ⟨π', Γ', hΓ', rfl⟩ := hu'
  let Γ₂ : Path (permC π x) (permC (π' * π) x) := (Γ'.map (permC π).continuous).cast rfl rfl
  refine ⟨π' * π, Γ.trans Γ₂, fun t => ?_, ?_⟩
  · rw [Path.trans_apply, Path.trans_apply]
    split_ifs
    · exact hΓ _
    · exact isRoots_perm (hΓ' _) π
  · have e : transp ρ κ c Γ₂ = _ := transp_perm ρ κ c π Γ'
    rw [permU_mul, transp_trans, e]
    group

end QOU.Mass.RootHalfTurn
