import QOU.Transcendental.MathlibExt.InvariantClassNaturality.FormsComm

/-!
# The class of an invariant form is natural in the group, step 2 of 3: `homologyMap_invariantClass`

The overview is in `QOU.Transcendental.MathlibExt.InvariantClassNaturality`.

Archimedean step: T3 `SmoothForms.SmoothAction.homologyMap_invariantClass`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace CategoryTheory

variable {Γ Γ' G E : Type} [Group Γ] [Group Γ'] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {f : Γ →* G} {f' : Γ' →* G} {α : Γ' →* Γ} {g : G}
  (h : ∀ γ, g * f (α γ) = f' γ * g)

namespace SmoothAction

/-- The action of `g` on the coefficients. -/
noncomputable def coeffMap :
    (Action.res _ α).obj (coeffRep (σ.comp f)) ⟶ coeffRep (σ.comp f') where
  hom := ModuleCat.ofHom (σ g : F →ₗ[ℝ] F)
  comm γ := ModuleCat.hom_ext <| LinearMap.ext fun v => DFunLike.congr_fun
    ((map_mul σ _ _).symm.trans ((congrArg σ (h γ)).trans (map_mul σ _ _))) v

/-- The action of `g` on the forms of degree `n`, as a map of representations. -/
noncomputable def formsMap (n : ℕ) :
    (Action.res _ α).obj (Rep.of ((A.comap f).formsρ (σ.comp f) n)) ⟶
      Rep.of ((A.comap f').formsρ (σ.comp f') n) where
  hom := ModuleCat.ofHom (A.formsρ σ n g)
  comm γ := ModuleCat.hom_ext (A.forms_comm σ h n γ)

/-- The action of `g` on the forms, as a map of complexes. -/
noncomputable def resMap : groupCohomology.ResMap α ((A.comap f).formsComplex (σ.comp f))
    ((A.comap f').formsComplex (σ.comp f')) where
  f n := A.formsMap σ h n
  comm n := by
    rw [formsComplex_d, formsComplex_d]
    exact Action.hom_ext _ _ (ModuleCat.hom_ext (LinearMap.ext fun η => A.d_formsρ σ g η))

/-- The classes of the invariant forms of `G` correspond. -/
theorem homologyMap_invariantClass {n : ℕ} (hcl : ∀ η ∈ (A.formsρ σ n).invariants, d η = 0)
    (η : (A.formsρ σ n).invariants) :
    HomologicalComplex.homologyMap (A.resMap σ h).invariants n (A.invariantClass σ f hcl η) =
      A.invariantClass σ f' hcl η := by
  have h₁ : A.restrictInvariants σ f n ≫ (A.resMap σ h).invariants.f n =
      A.restrictInvariants σ f' n :=
    ModuleCat.hom_ext (LinearMap.ext fun η => Subtype.ext (η.2 g))
  have h₂ : ((A.restrictedComplex σ f).liftCycles (A.restrictInvariants σ f n) (n + 1) (by simp)
      (A.restrictInvariants_d σ f hcl) ≫ (A.restrictedComplex σ f).homologyπ n) ≫
        HomologicalComplex.homologyMap (A.resMap σ h).invariants n =
      (A.restrictedComplex σ f').liftCycles (A.restrictInvariants σ f' n) (n + 1) (by simp)
        (A.restrictInvariants_d σ f' hcl) ≫ (A.restrictedComplex σ f').homologyπ n := by
    rw [Category.assoc, HomologicalComplex.homologyπ_naturality, ← Category.assoc]
    refine congrArg (· ≫ _) ?_
    rw [← cancel_mono ((A.restrictedComplex σ f').iCycles n), Category.assoc,
      HomologicalComplex.cyclesMap_i, HomologicalComplex.liftCycles_i_assoc, h₁,
      HomologicalComplex.liftCycles_i]
  exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h₂) η

end SmoothAction

end MathlibExt.SmoothForms
