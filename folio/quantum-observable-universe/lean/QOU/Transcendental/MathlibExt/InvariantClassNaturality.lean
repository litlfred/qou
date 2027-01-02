import QOU.Transcendental.MathlibExt.InvariantClassNaturality.HomologyMapInvariantClass

/-!
# The class of an invariant form is natural in the group

Let `G` act by smooth maps on `U`, and let `f : Γ → G`, `f' : Γ' → G` and `α : Γ' → Γ` be
homomorphisms such that `f'` and `f ∘ α` are conjugate by an element `g` of `G`.  The action of `g`
on the forms maps the `Γ`-invariant forms to the `Γ'`-invariant forms, and the comparison with group
cohomology turns this map into the map in cohomology for `α` and the action of `g` on the
coefficients.  An invariant form of `G` is fixed by `g`, so its classes in the cohomology of `Γ` and
of `Γ'` correspond.

* `SmoothForms.SmoothAction.resMap`: the action of `g` as a map of complexes.
* `SmoothForms.Cutoff.invariantFormsIso_res`: the comparison is natural.
* `SmoothForms.SmoothAction.homologyMap_invariantClass`: the classes of the invariant forms of `G`.

Archimedean step: T3 `SmoothForms.Cutoff.invariantFormsIso_res`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace CategoryTheory

variable {Γ Γ' G E : Type} [Group Γ] [Group Γ'] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {f : Γ →* G} {f' : Γ' →* G} {α : Γ' →* Γ} {g : G}
  (h : ∀ γ, g * f (α γ) = f' γ * g)

/-- **The comparison of invariant forms with group cohomology is natural in the group.** -/
theorem Cutoff.invariantFormsIso_res [CompleteSpace F] {p : E} (c : Cutoff (A.comap f))
    (c' : Cutoff (A.comap f')) (hU : (U : Set E).Nonempty) (hp : StarConvex ℝ p (U : Set E))
    (n : ℕ) :
    HomologicalComplex.homologyMap (A.resMap σ h).invariants n ≫
        (c'.invariantFormsIso (σ.comp f') hU hp n).hom =
      (c.invariantFormsIso (σ.comp f) hU hp n).hom ≫
        groupCohomology.map α (SmoothAction.coeffMap σ h) n := by
  unfold Cutoff.invariantFormsIso
  refine groupCohomology.augmentedResolutionIso_res (A.resMap σ h) _ _ _ _ _ _ _ ?_ _ _ _ _ _ _ n
  exact Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun v =>
    (A.formsρ_const σ g v).symm))

end MathlibExt.SmoothForms
