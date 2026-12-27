import QOU.Transcendental.MathlibExt.StableStraightClass.ExistsIndStraight

/-!
# Straight classes on the stable general linear group, step 9 of 10: `straightClass_smul`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.straightClass_smul`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open StandardForm CategoryTheory SmoothForms OrderedClique

variable {Γ : Type} [Group Γ]

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]

/-- The class is linear in the form. -/
theorem straightClass_smul (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) {p : ℕ} (r : ℝ)
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) (z) :
    straightClass hA f (r • β) z = r * straightClass hA f β z := by
  obtain ⟨w, hw⟩ := exists_chain_straightClass hA f p z
  rw [hw, hw]
  have e (l : List Γ) : listIntegral hA p (invForm (r • β)) (l.map (orbitPt f)) =
      r * listIntegral hA p (invForm β) (l.map (orbitPt f)) := by
    have : invForm (r • β) = r • invForm β := congrArg Subtype.val (map_smul (invariantForms p).symm r β)
    rw [this, listIntegral, listIntegral]
    split_ifs
    · exact map_smul _ _ _
    · exact (mul_zero r).symm
  simp only [value, Finsupp.linearCombination_apply, e, Finsupp.sum, Finset.mul_sum, mul_smul_comm]

end MathlibExt.HermitianSquares
