import QOU.Transcendental.MathlibExt.InvariantFormsComparison.FormsRhoConst

/-!
# Group cohomology as the cohomology of invariant forms

Let a group `Γ` act by smooth maps on a nonempty star-shaped open subset `U` of a real normed
space, and by continuous linear maps `σ(g)` on a Banach space `F`.  If the action on `U` has a
cutoff function, then the cohomology of the complex of `Γ`-invariant smooth `F`-valued forms on
`U` is `H^n(Γ; F)`.  The action need not be free, and `Γ` may have torsion.

The proof is the comparison theorem for acyclic resolutions: the forms on `U` resolve `F` by the
Poincaré lemma, and they are acyclic by averaging with the cutoff function.

* `SmoothForms.SmoothAction.formsComplex`: the de Rham complex as a complex of representations.
* `SmoothForms.Cutoff.invariantFormsIso`: the comparison.

Archimedean step: T3 `SmoothForms.SmoothAction.formsComplex_d`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : Γ →* (F →L[ℝ] F))

namespace SmoothAction

/-- The exterior derivative as a map of representations. -/
noncomputable def dHom (n : ℕ) : A.formsRep σ n ⟶ A.formsRep σ (n + 1) where
  hom := ModuleCat.ofHom d
  comm g := ModuleCat.hom_ext (LinearMap.ext fun η => A.d_formsρ σ g η)

/-- The de Rham complex of `U` as a complex of representations of `Γ`. -/
noncomputable def formsComplex : CochainComplex (Rep ℝ Γ) ℕ :=
  CochainComplex.of (A.formsRep σ) (A.dHom σ) fun _ =>
    Action.hom_ext _ _ (ModuleCat.hom_ext (LinearMap.ext d_d))

/-- The inclusion of the constants into the forms of degree zero. -/
noncomputable def constHom : coeffRep σ ⟶ (A.formsComplex σ).X 0 where
  hom := ModuleCat.ofHom (const U)
  comm g := ModuleCat.hom_ext (LinearMap.ext fun v => (A.formsρ_const σ g v).symm)

theorem formsComplex_d (n : ℕ) : (A.formsComplex σ).d n (n + 1) = A.dHom σ n :=
  CochainComplex.of_d _ _ _ n

end SmoothAction

namespace Cutoff

variable {A} (c : Cutoff A) [CompleteSpace F] {p : E}

/-- **Group cohomology is the cohomology of invariant forms**: if the action of `Γ` on a
star-shaped open set has a cutoff function, then the complex of invariant smooth `F`-valued
forms computes `H^n(Γ; F)`. -/
noncomputable def invariantFormsIso (hU : (U : Set E).Nonempty)
    (hp : StarConvex ℝ p (U : Set E)) (n : ℕ) :
    (groupCohomology.invariantsComplex (A.formsComplex σ)).homology n ≅
      groupCohomology (coeffRep σ) n :=
  groupCohomology.augmentedResolutionIso (A.constHom σ)
    (fun n => (Rep.exactAt_iff _ n).2 (by
      rw [A.formsComplex_d, A.formsComplex_d]
      exact fun η h => exists_d_eq hp η h))
    (fun i _ => c.isZero_groupCohomology σ i)
    (const_injective hU)
    (by
      rw [A.formsComplex_d]
      exact Action.hom_ext _ _ (ModuleCat.hom_ext (LinearMap.ext d_const)))
    (by
      rw [A.formsComplex_d]
      exact fun η h => exists_const_eq hp η h) n

end Cutoff

end MathlibExt.SmoothForms
