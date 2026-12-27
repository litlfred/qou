import QOU.Transcendental.MathlibExt.StarHomNaturality.InvariantFormsIsoRes

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 5 of 9: `restrict_pull`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `SmoothForms.EquivariantMap.restrict_pull`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace CategoryTheory
open scoped ContDiff

variable {G G' E E' : Type} [Group G] [Group G'] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] {U : Opens E} {U' : Opens E'}

namespace EquivariantMap

variable {A' : SmoothAction G' U'} {A : SmoothAction G U} {ρ : G' →* G}
  (φ : EquivariantMap A' A ρ) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {σ : G →* (F →L[ℝ] F)} {σ' : G' →* (F →L[ℝ] F)} (hσ : ∀ g, σ (ρ g) = σ' g)

variable {Γ Γ' : Type} [Group Γ] [Group Γ'] {f : Γ →* G} {f' : Γ' →* G'} {α : Γ' →* Γ}
  (h : ∀ γ, f (α γ) = ρ (f' γ))

theorem restrict_pull (n : ℕ) :
    A.restrictInvariants σ f n ≫ (φ.resMap hσ h).invariants.f n =
      φ.pullInvariantsHom hσ n ≫ A'.restrictInvariants σ' f' n := by
  refine ModuleCat.hom_ext (LinearMap.ext fun η => ?_)
  rw [ModuleCat.hom_comp, ModuleCat.hom_comp, LinearMap.comp_apply, LinearMap.comp_apply]
  exact Subtype.ext rfl

end EquivariantMap

end MathlibExt.SmoothForms
