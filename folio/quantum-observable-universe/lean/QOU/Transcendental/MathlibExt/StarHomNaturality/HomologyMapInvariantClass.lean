import QOU.Transcendental.MathlibExt.StarHomNaturality.RestrictPull

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 6 of 9: `homologyMap_invariantClass`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `SmoothForms.EquivariantMap.homologyMap_invariantClass`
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

/-- The classes of an invariant form and of its pullback correspond. -/
theorem homologyMap_invariantClass {n : ℕ}
    (hcl : ∀ η ∈ (A.formsρ σ n).invariants, d η = 0)
    (hcl' : ∀ η ∈ (A'.formsρ σ' n).invariants, d η = 0)
    (η : (A.formsρ σ n).invariants) :
    HomologicalComplex.homologyMap (φ.resMap hσ h).invariants n (A.invariantClass σ f hcl η) =
      A'.invariantClass σ' f' hcl' (φ.pullInvariants hσ n η) := by
  have h₁ : A.restrictInvariants σ f n ≫ (φ.resMap hσ h).invariants.f n =
      φ.pullInvariantsHom hσ n ≫ A'.restrictInvariants σ' f' n :=
    φ.restrict_pull hσ h n
  have h₂ : ((A.restrictedComplex σ f).liftCycles (A.restrictInvariants σ f n) (n + 1) (by simp)
      (A.restrictInvariants_d σ f hcl) ≫ (A.restrictedComplex σ f).homologyπ n) ≫
        HomologicalComplex.homologyMap (φ.resMap hσ h).invariants n =
      φ.pullInvariantsHom hσ n ≫
      (A'.restrictedComplex σ' f').liftCycles (A'.restrictInvariants σ' f' n) (n + 1) (by simp)
        (A'.restrictInvariants_d σ' f' hcl') ≫ (A'.restrictedComplex σ' f').homologyπ n := by
    rw [Category.assoc, HomologicalComplex.homologyπ_naturality, ← Category.assoc,
      ← Category.assoc (φ.pullInvariantsHom hσ n)]
    refine congrArg (· ≫ _) ?_
    rw [← cancel_mono ((A'.restrictedComplex σ' f').iCycles n), Category.assoc,
      HomologicalComplex.cyclesMap_i, HomologicalComplex.liftCycles_i_assoc, h₁, Category.assoc,
      HomologicalComplex.liftCycles_i]
  exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h₂) η

end EquivariantMap

end MathlibExt.SmoothForms
