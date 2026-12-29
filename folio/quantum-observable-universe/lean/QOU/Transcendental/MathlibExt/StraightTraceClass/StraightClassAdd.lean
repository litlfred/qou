import QOU.Transcendental.MathlibExt.StraightTraceClass.ExistsChainStraightClass

/-!
# The straight classes of the standard trace forms, step 2 of 9: `straightClass_add`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.straightClass_add`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The class is additive in the form. -/
theorem straightClass_add (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) {p : ℕ}
    (β β' : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) (z) :
    straightClass hA f (β + β') z = straightClass hA f β z + straightClass hA f β' z := by
  obtain ⟨w, hw⟩ := exists_chain_straightClass hA f p z
  rw [hw, hw, hw]
  have e (l : List Γ) : listIntegral hA p (invForm (β + β')) (l.map (orbitPt f)) =
      listIntegral hA p (invForm β) (l.map (orbitPt f)) + listIntegral hA p (invForm β') (l.map (orbitPt f)) := by
    have : invForm (β + β') = invForm β + invForm β' := congrArg Subtype.val (map_add (invariantForms p).symm β β')
    rw [this]
    exact listIntegral_add _ _ _ _ _
  simp only [value, Finsupp.linearCombination_apply, e, smul_add]
  exact Finsupp.sum_add

end MathlibExt.HermitianSquares
