import QOU.Transcendental.MassTheory.RootHalfTurn.ValTrans

/-!
# The representation of the fundamental group by the KZ monodromy of the roots

Fix a parameter `z` with three different roots and an order `x` of them. A loop `γ` at `z` moves
the roots along a path `Γ` from `x` to `x ∘ π`. `exists_rep` gives the homomorphism `Θ` from the
fundamental group of the complement of the discriminant with `Θ(γ) = ρ(π) T(Γ)`: this is the
monodromy of the Knizhnik-Zamolodchikov connection on the unordered configurations, pulled back
along `z ↦ {X₀(z), X₁(z), X₂(z)}`.

Archimedean step: T3 exists_rep
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- **The monodromy representation.** -/
lemma exists_rep {z : Base} {x : confSet 3} (hx : IsRoots x z) :
    ∃ Θ : FundamentalGroup Base z →* Aˣ, ∀ (γ : Path z z) (u : Aˣ), Val ρ κ c x γ u →
      Θ (FundamentalGroup.fromPath ⟦γ⟧) = u := by
  choose v hv using exists_val ρ κ c hx
  let f : Path.Homotopic.Quotient z z → Aˣ :=
    Quotient.lift v fun γ γ' h => val_unique ρ κ c h (hv γ) (hv γ')
  refine ⟨MonoidHom.mk' (fun p => f p.asHom) fun p q => ?_, fun γ u hu =>
    val_unique ρ κ c (Path.Homotopic.refl γ) (hv γ) hu⟩
  rw [FundamentalGroup.mul_def]
  change f (q.asHom.trans p.asHom) = f p.asHom * f q.asHom
  generalize p.asHom = a
  generalize q.asHom = b
  induction a using Quotient.inductionOn with | _ γ =>
  induction b using Quotient.inductionOn with | _ γ' =>
  exact val_unique ρ κ c (Path.Homotopic.refl _) (hv _) (val_trans ρ κ c (hv γ') (hv γ))

end QOU.Mass.RootHalfTurn
