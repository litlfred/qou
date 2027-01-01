import QOU.Transcendental.MathlibExt.StraightTraceClass.StraightClassZero

/-!
# The straight classes of the standard trace forms, step 4 of 9: `straightClass_starHom`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.straightClass_starHom`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The linear forms are natural for a homomorphism of algebras with involution. -/
theorem straightClass_starHom (hA : Convex ℝ (squares A)) (hA' : Convex ℝ (squares A')) (θ : A' →⋆ₐ[ℝ] A)
    (f : Γ →* Aˣ) (f' : Γ →* A'ˣ) (h : ∀ γ, f γ = Units.map (θ : A' →* A) (f' γ)) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) (z) :
    straightClass hA f β z = straightClass hA' f' (pullUnitary θ p β) z := by
  refine fullMap_congr (funext fun l => ?_) (isCocycle_straight hA f (orbitPt f) (orbitPt_smul f) β univ)
    (isCocycle_straight hA' f' (orbitPt f') (orbitPt_smul f') (pullUnitary θ p β) univ) _
  have h₁ : invForm (pullUnitary θ p β) = pull (hermMap θ) (hermMap θ).contDiff.contDiffOn (coneMap θ).mapsTo (invForm β) :=
    (congrArg Subtype.val (pullInvariants_invariantForms_symm θ β)).symm
  rw [h₁]
  refine Eq.trans ?_ (listIntegral_pull hA' hA _ _ _ _ _).symm
  rw [List.map_map]
  refine congrArg _ (List.map_congr_left fun γ _ => Subtype.ext ?_)
  refine Eq.trans ?_ ((coneMap θ).map_act (f' γ) 1 one_mem_squares).symm
  change (action A).act (f γ) 1 = (action A).act _ (hermMap θ 1)
  rw [h, hermMap_one]

end MathlibExt.HermitianSquares
