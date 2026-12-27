import QOU.Transcendental.MathlibExt.StarHomNaturality.HermMapOne

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 8 of 9: `pullInvariants_invariantForms_symm`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `HermitianSquares.pullInvariants_invariantForms_symm`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms
open scoped ContDiff

variable {A A' : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A] [NormedRing A'] [NormedAlgebra ℝ A']
  [StarRing A'] [StarModule ℝ A'] [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  (θ : A' →⋆ₐ[ℝ] A)

/-- The homomorphism as an equivariant map of the cones. -/
noncomputable def coneMap : EquivariantMap (action A') (action A) (Units.map (θ : A' →* A)) where
  toFun := hermMap θ
  contDiffOn := (hermMap θ).contDiff.contDiffOn
  mapsTo := by
    rintro a ⟨g, hg⟩
    refine ⟨Units.map (θ : A' →* A) g, ?_⟩
    change θ _ = _
    rw [hg, map_mul, map_star]
    rfl
  map_act g a _ := Subtype.ext <| by
    refine Eq.trans ?_ (coe_sandwich _ _).symm
    refine (congrArg θ (coe_sandwich (g : A') a)).trans ?_
    rw [map_mul, map_mul, map_star]
    rfl

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The pullback of the alternating forms fixed by the unitary group. -/
noncomputable def pullUnitary (n : ℕ) :
    (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1 →ₗ[ℝ]
      (action A').isotropyInvariants (1 : A'ˣ →* (F →L[ℝ] F)) n 1 :=
  LinearMap.restrict (ContinuousAlternatingMap.compContinuousLinearMapₗ (hermMap θ)) fun β hβ =>
    (isotropyInvariants_iff _).2 fun u hu v => by
      refine Eq.trans ?_ ((isotropyInvariants_iff β).1 hβ (Units.map (θ : A' →* A) u) ?_
        fun i => hermMap θ (v i))
      · refine congrArg β (funext fun i => Subtype.ext ?_)
        refine Eq.trans ?_ (coe_sandwich _ _).symm
        refine (congrArg θ (coe_sandwich (u : A') (v i))).trans ?_
        rw [map_mul, map_mul, map_star]
        rfl
      · refine Eq.trans ?_ ((congrArg θ hu).trans (map_one θ))
        rw [map_mul, map_star]
        rfl

omit [FiniteDimensional ℝ A] in
theorem pullInvariants_invariantForms_symm
    (β : (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1) :
    (coneMap θ).pullInvariants (σ := 1) (σ' := 1) (fun _ => rfl) n ((invariantForms n).symm β) =
      (invariantForms n).symm (pullUnitary θ n β) := by
  refine (LinearEquiv.eq_symm_apply _).2 (Subtype.ext ?_)
  have h₁ := invariantForms_symm_apply_one β
  refine (pull_apply (coneMap θ).contDiffOn (coneMap θ).mapsTo _ one_mem_squares).trans ?_
  have h₂ : (coneMap θ).toFun 1 = 1 := hermMap_one θ
  have h₃ : fderiv ℝ (coneMap θ).toFun 1 = hermMap θ := (hermMap θ).fderiv
  rw [h₂, h₃]
  exact congrArg (·.compContinuousLinearMap (hermMap θ)) h₁

end MathlibExt.HermitianSquares
