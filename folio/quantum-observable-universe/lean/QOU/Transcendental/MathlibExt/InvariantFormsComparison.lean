import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic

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

Archimedean step: T3 `SmoothForms.exists_d_eq`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

section

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E}

/-- The constant forms of degree zero. -/
noncomputable def const (U : Opens E) : F →ₗ[ℝ] smoothForms F U 0 where
  toFun v := ofFun (fun _ => ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) v)
    contDiffOn_const
  map_add' v w := by
    refine ext fun x hx => ?_
    rw [Submodule.coe_add, Pi.add_apply, ofFun_apply contDiffOn_const hx,
      ofFun_apply contDiffOn_const hx, ofFun_apply contDiffOn_const hx]
    rfl
  map_smul' c v := by
    refine ext fun x hx => ?_
    rw [Submodule.coe_smul, Pi.smul_apply, ofFun_apply contDiffOn_const hx,
      ofFun_apply contDiffOn_const hx]
    rfl

theorem const_apply (v : F) {x : E} (hx : x ∈ U) :
    (const U v).1 x = ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) v :=
  ofFun_apply contDiffOn_const hx

theorem const_injective (hU : (U : Set E).Nonempty) :
    Function.Injective (const U : F →ₗ[ℝ] smoothForms F U 0) := by
  obtain ⟨x, hx⟩ := hU
  intro v w h
  have h₁ := congrArg (fun η : smoothForms F U 0 => η.1 x 0) h
  simpa only [const_apply _ hx, ContinuousAlternatingMap.constOfIsEmpty_apply] using h₁

theorem d_const (v : F) : d (const U v) = 0 := by
  refine ext fun x hx => ?_
  rw [d_apply _ hx, show extDeriv (const U v).1 x = _ from
    (ofFun_eventuallyEq contDiffOn_const hx).extDeriv_eq, extDeriv_constOfIsEmpty]
  ext w
  simp

variable [CompleteSpace F] {p : E}

/-- The Poincaré lemma for smooth forms on a star-shaped open set. -/
theorem exists_d_eq (hp : StarConvex ℝ p (U : Set E)) {n : ℕ} (η : smoothForms F U (n + 1))
    (h : d η = 0) : ∃ ζ : smoothForms F U n, d ζ = η := by
  obtain ⟨ζ, h₁, h₂⟩ := Poincare.exists_extDeriv_eq (m := ⊤) U.isOpen hp le_top η.2.1
    fun x hx => by rw [← d_apply η hx, h]; rfl
  refine ⟨ofFun ζ h₁, ext fun x hx => ?_⟩
  rw [d_apply _ hx, (ofFun_eventuallyEq h₁ hx).extDeriv_eq, h₂ x hx]

/-- A closed form of degree zero on a star-shaped open set is constant. -/
theorem exists_const_eq (hp : StarConvex ℝ p (U : Set E)) (η : smoothForms F U 0)
    (h : d η = 0) : ∃ v : F, const U v = η := by
  refine ⟨η.1 p 0, ext fun x hx => ?_⟩
  rw [const_apply _ hx, Poincare.eq_of_extDeriv_eq_zero U.isOpen hp
    (η.2.1.of_le (by simp)) (fun x hx => by rw [← d_apply η hx, h]; rfl) hx]
  ext v
  rw [ContinuousAlternatingMap.constOfIsEmpty_apply, Subsingleton.elim v 0]

end

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : Γ →* (F →L[ℝ] F))

/-- The representation on `F` underlying a homomorphism to continuous linear maps. -/
noncomputable abbrev coeffRep : Rep ℝ Γ :=
  Rep.of ((ContinuousLinearMap.toLinearMapRingHom : (F →L[ℝ] F) →+* _).toMonoidHom.comp σ)

namespace SmoothAction

theorem d_formsρ {n : ℕ} (g : Γ) (η : smoothForms F U n) :
    d (A.formsρ σ n g η) = A.formsρ σ (n + 1) g (d η) :=
  (d_postcomp _ _).trans (congrArg _ (d_pull (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹) η))

theorem formsρ_const (g : Γ) (v : F) : A.formsρ σ 0 g (const U v) = const U (σ g v) := by
  refine ext fun x hx => ?_
  rw [A.formsρ_apply σ g _ hx, const_apply _ (A.mapsTo g⁻¹ hx), const_apply _ hx]
  rfl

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
