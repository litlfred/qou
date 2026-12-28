import QOU.Transcendental.MathlibExt.BasicMapNaturality

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 1 of 9: `pull_formsρ`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `SmoothForms.EquivariantMap.pull_formsρ`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace CategoryTheory
open scoped ContDiff

variable {G G' E E' : Type} [Group G] [Group G'] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] {U : Opens E} {U' : Opens E'}

/-- A smooth map between open sets that is equivariant for a homomorphism of groups. -/
structure EquivariantMap (A' : SmoothAction G' U') (A : SmoothAction G U) (ρ : G' →* G) where
  toFun : E' → E
  contDiffOn : ContDiffOn ℝ ∞ toFun U'
  mapsTo : MapsTo toFun U' U
  map_act (g : G') : ∀ x ∈ U', toFun (A'.act g x) = A.act (ρ g) (toFun x)

namespace EquivariantMap

variable {A' : SmoothAction G' U'} {A : SmoothAction G U} {ρ : G' →* G}
  (φ : EquivariantMap A' A ρ) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The pullback of forms. -/
noncomputable def pull (n : ℕ) : smoothForms F U n →ₗ[ℝ] smoothForms F U' n :=
  SmoothForms.pull φ.toFun φ.contDiffOn φ.mapsTo

variable {σ : G →* (F →L[ℝ] F)} {σ' : G' →* (F →L[ℝ] F)} (hσ : ∀ g, σ (ρ g) = σ' g)

include hσ in
theorem pull_formsρ (n : ℕ) (g : G') (η : smoothForms F U n) :
    φ.pull n (A.formsρ σ n (ρ g) η) =
      A'.formsρ σ' n g (φ.pull n η) := by
  have h₁ := pull_pull φ.contDiffOn φ.mapsTo (A.contDiffOn (ρ g)⁻¹) (A.mapsTo (ρ g)⁻¹)
    ((A.contDiffOn (ρ g)⁻¹).comp φ.contDiffOn φ.mapsTo) ((A.mapsTo (ρ g)⁻¹).comp φ.mapsTo)
    (fun _ _ => rfl) η
  have h₂ := pull_pull (A'.contDiffOn g⁻¹) (A'.mapsTo g⁻¹) φ.contDiffOn φ.mapsTo
    ((A.contDiffOn (ρ g)⁻¹).comp φ.contDiffOn φ.mapsTo) ((A.mapsTo (ρ g)⁻¹).comp φ.mapsTo)
    (fun x hx => by rw [φ.map_act _ x hx, map_inv]; rfl) η
  refine (pull_postcomp φ.contDiffOn φ.mapsTo (σ (ρ g)) _).trans ?_
  rw [hσ g]
  exact congrArg (postcomp (σ' g)) (h₁.trans h₂.symm)

end EquivariantMap

end MathlibExt.SmoothForms
