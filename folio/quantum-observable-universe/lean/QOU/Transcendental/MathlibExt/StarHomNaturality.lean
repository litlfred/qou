import QOU.Transcendental.MathlibExt.StarHomNaturality.PullInvariantsInvariantFormsSymm

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras

Let `ρ : G' → G` be a homomorphism of groups that act smoothly on open sets `U'` and `U`. An equivariant
smooth map `φ : U' → U` pulls invariant forms on `U` back to invariant forms on `U'`. If a group `Γ'` acts
through `f' : Γ' → G'` and `Γ` through `f : Γ → G`, with `α : Γ' → Γ` and `f ∘ α = ρ ∘ f'`, the class of
an invariant form in `H^n(Γ)` restricts to the class of its pullback in `H^n(Γ')`.

A homomorphism `θ : A' → A` of finite-dimensional C*-algebras with involution maps the cone of squares of
`A'` to that of `A`. So the classes of unitarily invariant alternating forms are natural for `θ`.

* `SmoothForms.EquivariantMap`: equivariant maps, and the pullback of forms.
* `SmoothForms.EquivariantMap.homologyMap_invariantClass`: the naturality of the classes.
* `HermitianSquares.hermMap`, `HermitianSquares.coneMap`: the maps given by `θ`.
* `HermitianSquares.map_trivialMap_starHom`: the naturality for `θ`.

Archimedean step: T3 `HermitianSquares.map_trivialMap_starHom`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms
open scoped ContDiff

variable {A A' : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A] [NormedRing A'] [NormedAlgebra ℝ A']
  [StarRing A'] [StarModule ℝ A'] [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  (θ : A' →⋆ₐ[ℝ] A)

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable [CompleteSpace F] {Γ Γ' : Type} [Group Γ] [Group Γ']
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (f' : Γ' →* A'ˣ) (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : A')‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A)) (hA' : StarConvex ℝ 1 (squares A')) {α : Γ' →* Γ}

/-- **The classes of the invariant forms are natural in the algebra.** -/
theorem map_trivialMap_starHom (h : ∀ γ, f (α γ) = Units.map (θ : A' →* A) (f' γ)) (n : ℕ)
    (β : (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1) :
    groupCohomology.restrict ℝ α F n (trivialMap f hf hA n β) =
      trivialMap f' hf' hA' n (pullUnitary θ n β) := by
  let η := (invariantForms (F := F) n).symm β
  have h₁ := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    ((coneMap θ).invariantFormsIso_res (F := F) (σ := 1) (σ' := 1) (fun _ => rfl) h (cutoff f hf) (cutoff f' hf')
      ⟨1, one_mem_squares⟩ hA ⟨1, one_mem_squares⟩ hA' n))
    ((action A).invariantClass 1 f (fun _ => d_eq_zero_of_invariant) η)
  have h₂ : groupCohomology.map α
      (EquivariantMap.coeffId (F := F) (σ := 1) (σ' := 1) (ρ := Units.map (θ : A' →* A))
        (fun _ => rfl) h) n
      (unitaryInvariantsMap f hf hA n β) =
        unitaryInvariantsMap f' hf' hA' n (pullUnitary θ n β) := by
    refine h₁.symm.trans ?_
    refine (congrArg (coneIso f' hf' hA' ((1 : A'ˣ →* (F →L[ℝ] F)).comp f') n).hom.hom
      ((coneMap θ).homologyMap_invariantClass (σ := 1) (σ' := 1) (fun _ => rfl) h (fun _ => d_eq_zero_of_invariant)
        (fun _ => d_eq_zero_of_invariant) η)).trans ?_
    rw [pullInvariants_invariantForms_symm]
    rfl
  let i := coeffRepOneIso (F := F) f
  let i' := coeffRepOneIso (F := F) f'
  have h₀ : (Rep.resFunctor α).map i.hom ≫ groupCohomology.trivialRes ℝ α F =
      EquivariantMap.coeffId (F := F) (σ := 1) (σ' := 1) (ρ := Units.map (θ : A' →* A)) (fun _ => rfl) h ≫ i'.hom :=
    Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun (v : F) => rfl))
  have h₃ := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    (groupCohomology.map_square i.hom i'.hom _ _ h₀ n)) (unitaryInvariantsMap f hf hA n β)
  rw [trivialMap_apply, trivialMap_apply, ← h₂]
  exact h₃

end MathlibExt.HermitianSquares
