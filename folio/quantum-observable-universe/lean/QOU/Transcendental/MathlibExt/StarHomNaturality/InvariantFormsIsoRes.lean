import QOU.Transcendental.MathlibExt.StarHomNaturality.PullComm

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 4 of 9: `invariantFormsIso_res`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `SmoothForms.EquivariantMap.invariantFormsIso_res`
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

/-- The pullback as a map of complexes over a homomorphism of discrete groups. -/
noncomputable def resMap : groupCohomology.ResMap α
    ((A.comap f).formsComplex (σ.comp f))
    ((A'.comap f').formsComplex (σ'.comp f')) where
  f n := { hom := ModuleCat.ofHom (φ.pull n)
           comm := fun γ => ModuleCat.hom_ext (φ.pull_comm hσ h n γ) }
  comm n := by
    rw [SmoothAction.formsComplex_d, SmoothAction.formsComplex_d]
    exact Action.hom_ext _ _ (ModuleCat.hom_ext (LinearMap.ext fun η =>
      (d_pull φ.contDiffOn φ.mapsTo η)))

/-- The comparison with group cohomology is natural for equivariant maps. -/
theorem invariantFormsIso_res [CompleteSpace F] {p : E} {p' : E'} (c : Cutoff (A.comap f))
    (c' : Cutoff (A'.comap f')) (hU : (U : Set E).Nonempty) (hp : StarConvex ℝ p (U : Set E))
    (hU' : (U' : Set E').Nonempty) (hp' : StarConvex ℝ p' (U' : Set E')) (n : ℕ) :
    HomologicalComplex.homologyMap (φ.resMap hσ h).invariants n ≫
        (c'.invariantFormsIso (σ'.comp f') hU' hp' n).hom =
      (c.invariantFormsIso (σ.comp f) hU hp n).hom ≫
        groupCohomology.map α (coeffId hσ h) n := by
  unfold Cutoff.invariantFormsIso
  refine groupCohomology.augmentedResolutionIso_res (φ.resMap hσ h) _ _ _ _ _ _ _ ?_ _ _ _ _ _ _ n
  refine Action.hom_ext _ _ (ModuleCat.hom_ext (LinearMap.ext fun (v : F) => ?_))
  refine ext fun x hx => ?_
  refine (ofFun_apply contDiffOn_const hx).trans (Eq.trans ?_
    (pull_apply φ.contDiffOn φ.mapsTo (const U v) hx).symm)
  rw [show (const U v).1 (φ.toFun x) = _ from ofFun_apply contDiffOn_const (φ.mapsTo hx)]
  exact ContinuousAlternatingMap.ext fun w => rfl

end EquivariantMap

end MathlibExt.SmoothForms
