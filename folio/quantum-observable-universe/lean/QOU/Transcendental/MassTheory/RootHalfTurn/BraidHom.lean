import QOU.Transcendental.MassTheory.RootHalfTurn.ExistsFaithful

/-!
# The braid of a loop of the parameter

A loop `γ` of the parameter `z` moves the three roots, and the motion is a braid. `exists_braid_hom`:
this defines a homomorphism `β : π₁(ℂ ∖ {Δ = 0}, z) → B₃`. For every representation `ρ` of `S₃` and every
coupling the monodromy of the Knizhnik-Zamolodchikov connection along the motion is the image of
`β γ`, conjugated by the transport from the base configuration.

By `exists_braid` the monodromy of each motion is that of a braid, the same for all `ρ` and `κ`. For
one choice of `ρ` and `κ` the representation of `B₃` is injective (`exists_faithful`), so the braid is
unique and depends multiplicatively on `γ`.

Archimedean step: T1 exists_braid_hom
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- `β` is the map that sends a loop of the parameter to the braid of the roots, where the base
configuration is joined to the roots `x` by `α`. -/
def IsBraidOfRoots {z : Base} {x : confSet 3} (α : Path (bp 1) x)
    (β : FundamentalGroup Base z →* BraidGroup 2) : Prop :=
  ∀ (γ : Path z z) (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)),
    (∀ t, IsRoots (Γ t) (γ t)) → braidPerm 2 (β (FundamentalGroup.fromPath ⟦γ⟧)) = π ∧
      ∀ (A : Type) [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
        (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ),
        permU ρ π * transp ρ κ c Γ = transp ρ κ c α *
          kzBraidRep ρ κ c (β (FundamentalGroup.fromPath ⟦γ⟧)) * (transp ρ κ c α)⁻¹

/-- Every element of the fundamental group is the class of a loop. -/
lemma exists_loop {z : Base} (p : FundamentalGroup Base z) :
    ∃ γ : Path z z, FundamentalGroup.fromPath ⟦γ⟧ = p := by
  obtain ⟨γ, h⟩ := Quotient.exists_rep (s := Path.Homotopic.setoid z z) p.asHom
  exact ⟨γ, congrArg FundamentalGroup.fromPath h⟩

/-- **The braid of the roots is a homomorphism** `π₁(ℂ ∖ {Δ = 0}, z) → B₃`. -/
theorem exists_braid_hom {z : Base} {x : confSet 3} (hx : IsRoots x z) (α : Path (bp 1) x) :
    ∃ β : FundamentalGroup Base z →* BraidGroup 2, IsBraidOfRoots α β := by
  obtain ⟨A, _, _, _, ρ, κ, hinj⟩ := exists_faithful
  obtain ⟨Θ, hΘ⟩ := exists_rep ρ κ 0 hx
  have hex : ∀ p, ∃ b : BraidGroup 2,
      kzBraidRep ρ κ 0 b = (transp ρ κ 0 α)⁻¹ * Θ p * transp ρ κ 0 α := fun p => by
    obtain ⟨γ, rfl⟩ := exists_loop p
    obtain ⟨_, π, Γ, h, rfl⟩ := exists_val ρ κ 0 hx γ
    obtain ⟨b, -, hb⟩ := exists_braid π α Γ
    exact ⟨b, by rw [hΘ γ _ ⟨π, Γ, h, rfl⟩, hb A ρ κ 0]; group⟩
  choose β hβ using hex
  refine ⟨MonoidHom.mk' β fun p p' => hinj ?_, fun γ π Γ h => ?_⟩
  · rw [hβ, map_mul (kzBraidRep ρ κ 0), hβ, hβ, map_mul]; group
  · obtain ⟨b, h1, h2⟩ := exists_braid π α Γ
    have e : β (FundamentalGroup.fromPath ⟦γ⟧) = b := hinj (by
      rw [hβ, hΘ γ _ ⟨π, Γ, h, rfl⟩, h2 A ρ κ 0]; group)
    change braidPerm 2 (β _) = π ∧ _
    rw [e]
    refine ⟨h1, fun A _ _ _ ρ κ c => ?_⟩
    change _ = _ * kzBraidRep ρ κ c (β _) * _
    rw [e]
    exact h2 A ρ κ c

end QOU.Mass.RootHalfTurn
