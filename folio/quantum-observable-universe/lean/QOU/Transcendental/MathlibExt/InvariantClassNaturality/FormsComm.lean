import MathlibExt.GroupCohomologyNaturality
import QOU.Transcendental.MathlibExt.InvariantClass

/-!
# The class of an invariant form is natural in the group, step 1 of 3: `forms_comm`

The overview is in `QOU.Transcendental.MathlibExt.InvariantClassNaturality`.

Archimedean step: T3 `SmoothForms.SmoothAction.forms_comm`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace CategoryTheory

variable {Γ Γ' G E : Type} [Group Γ] [Group Γ'] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {f : Γ →* G} {f' : Γ' →* G} {α : Γ' →* Γ} {g : G}
  (h : ∀ γ, g * f (α γ) = f' γ * g)

namespace SmoothAction

include h in
theorem forms_comm (n : ℕ) (γ : Γ') :
    A.formsρ σ n g ∘ₗ (A.comap f).formsρ (σ.comp f) n (α γ) =
      (A.comap f').formsρ (σ.comp f') n γ ∘ₗ A.formsρ σ n g := by
  have h₁ : (A.comap f).formsρ (σ.comp f) n (α γ) = A.formsρ σ n (f (α γ)) :=
    LinearMap.ext fun η => A.formsρ_comap σ f _ η
  have h₂ : (A.comap f').formsρ (σ.comp f') n γ = A.formsρ σ n (f' γ) :=
    LinearMap.ext fun η => A.formsρ_comap σ f' _ η
  rw [h₁, h₂]
  exact (map_mul (A.formsρ σ n) _ _).symm.trans
    ((congrArg (A.formsρ σ n) (h γ)).trans (map_mul (A.formsρ σ n) _ _))

end SmoothAction

end MathlibExt.SmoothForms
