import QOU.Transcendental.MathlibExt.StraightClass

/-!
# The straight classes of the standard trace forms, step 1 of 9: `exists_chain_straightClass`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.exists_chain_straightClass`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The value of the linear form on a class is given by one chain for all forms and all homomorphisms. -/
theorem exists_chain_straightClass (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) (p : ℕ)
    (z : groupHomology (Rep.trivial ℚ Γ ℚ) p) : ∃ w : List Γ →₀ ℚ,
      ∀ β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1,
        straightClass hA f β z = value ℚ (fun l => listIntegral hA p (invForm β) (l.map (orbitPt f))) w := by
  obtain ⟨w, -, hw⟩ := exists_chain (k := ℚ) (V := Γ) univ_sublistClosed (fun _ _ _ => trivial) (n := p)
    (fun i _ => acyc_univ i) trivial z
  exact ⟨w, fun β => hw ℝ _ (isCocycle_straight hA f (orbitPt f) (orbitPt_smul f) β univ)⟩

end MathlibExt.HermitianSquares
