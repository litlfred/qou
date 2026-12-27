import QOU.Transcendental.MathlibExt.StarHomNaturality.PullMemInvariants

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 3 of 9: `pull_comm`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `SmoothForms.EquivariantMap.pull_comm`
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

/-- The pullback of the invariant forms. -/
noncomputable def pullInvariants (n : ℕ) :
    (A.formsρ σ n).invariants →ₗ[ℝ]
      (A'.formsρ σ' n).invariants :=
  LinearMap.restrict (φ.pull n) fun _ => φ.pull_mem_invariants hσ

/-- The pullback of the invariant forms, as a morphism. -/
noncomputable def pullInvariantsHom (n : ℕ) :
    ModuleCat.of ℝ (A.formsρ σ n).invariants ⟶ ModuleCat.of ℝ (A'.formsρ σ' n).invariants :=
  ModuleCat.ofHom (φ.pullInvariants hσ n)

variable {Γ Γ' : Type} [Group Γ] [Group Γ'] {f : Γ →* G} {f' : Γ' →* G'} {α : Γ' →* Γ}
  (h : ∀ γ, f (α γ) = ρ (f' γ))

/-- The identity on the trivial coefficients. -/
noncomputable def coeffId (hσ : ∀ g, σ (ρ g) = σ' g) (h : ∀ γ, f (α γ) = ρ (f' γ)) :
    (Action.res _ α).obj (coeffRep (σ.comp f)) ⟶
      coeffRep (σ'.comp f') where
  hom := ModuleCat.ofHom LinearMap.id
  comm γ := ModuleCat.hom_ext <| LinearMap.ext fun v =>
    DFunLike.congr_fun ((congrArg σ (h γ)).trans (hσ (f' γ))) v

include hσ h in
theorem pull_comm (n : ℕ) (γ : Γ') :
    φ.pull n ∘ₗ (A.comap f).formsρ (σ.comp f) n (α γ) =
      (A'.comap f').formsρ (σ'.comp f') n γ ∘ₗ φ.pull n :=
  LinearMap.ext fun η => by
    refine (congrArg (φ.pull n) ((A.formsρ_comap σ f (α γ) η).trans ?_)).trans
      ((φ.pull_formsρ hσ n (f' γ) η).trans (A'.formsρ_comap σ' f' γ _).symm)
    rw [h]

end EquivariantMap

end MathlibExt.SmoothForms
