import QOU.Transcendental.MathlibExt.StraightComparison.ListIntegralFormsRho

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 11 of 12: `classForm_trivialMap`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.HermitianSquares.classForm_trivialMap`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set CategoryTheory groupHomology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A] {Γ : Type} [Group Γ]

attribute [local instance] Module.injective_of_isSemisimpleRing

/-- **The class of an invariant form in group cohomology is given by the integrals over straight simplices.** -/
theorem classForm_trivialMap (hA : Convex ℝ (squares A)) (hA' : StarConvex ℝ 1 (squares A)) (f : Γ →* Aˣ)
    (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) :
    KTheory.classForm ℚ ℝ ℝ Γ p (trivialMap f hf hA' p β) = straightClass hA f β := by
  refine LinearMap.ext fun z => ?_
  obtain ⟨z, hz, rfl⟩ := exists_cycClass z
  let σ : Γ →* (ℝ →L[ℝ] ℝ) := (1 : Aˣ →* (ℝ →L[ℝ] ℝ)).comp f
  let B := (action A).comap f
  have hd : ∀ l : List Γ, Degenerate l → listIntegral hA p (invForm β) (l.map (orbitPt f)) = 0 := by
    rintro _ ⟨l₁, a, l₂, rfl⟩
    rw [List.map_append, List.map_cons, List.map_cons]
    exact listIntegral_degenerate hA _ _ _ _ _
  obtain ⟨x, hx, e₁⟩ : ∃ x : groupCohomology.cocycles (coeffRep σ) p,
      (∀ g, (groupCohomology.iCocycles _ p x g : ℝ) = listIntegral hA p (invForm β) ((front (1 : Γ) p [] g).map (orbitPt f))) ∧
        unitaryInvariantsMap f hf hA' p β = groupCohomology.π _ p x := by
    let η := (invariantForms (A := A) p).symm β
    let w := (groupCohomology.invariantsComplex (B.formsComplex σ)).liftCycles
      ((action A).restrictInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) f p) (p + 1) (by simp)
      ((action A).restrictInvariants_d (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) f fun _ => d_eq_zero_of_invariant) η
    have hw : ((groupCohomology.invariantsComplex (B.formsComplex σ)).iCycles p w).1 = invForm β :=
      congrArg Subtype.val ((action A).iCycles_liftCycles_restrictInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) f
        (fun _ => d_eq_zero_of_invariant) η)
    obtain ⟨x, hx, e₁⟩ := groupCohomology.exists_augmentedResolutionIso (B.constHom σ) _ _ _ _ _
      (formsContraction B σ hA (orbitPt f 1)) (listInt hA 0 [orbitPt f 1]) (listInt_comp_op B σ hA (orbitPt f 1)) p w
    refine ⟨x, fun g => ?_, e₁⟩
    refine Eq.trans ?_ ((hx g).trans ?_)
    · exact (listInt_const B σ hA (orbitPt f 1) _).symm
    · rw [hw]
      exact path_listInt B σ hA (orbitPt f) 1 (fun g q η l => listIntegral_formsρ hA f g q η l) (invForm β) p 0 _ [] g
  obtain ⟨x', hx', e₂⟩ := groupCohomology.map_π (coeffRepOneIso (F := ℝ) f).hom x
  have e₃ : trivialMap f hf hA' p β = groupCohomology.π _ p x' :=
    (trivialMap_apply f hf hA' p β).trans ((congrArg _ e₁).trans e₂)
  rw [e₃, KTheory.classForm_cycClass ℚ ℝ ℝ x' hz]
  refine Eq.trans ?_ (fullMap_cycClass (1 : Γ) (isCocycle_straight hA f (orbitPt f) (orbitPt_smul f) β univ) hd hz).symm
  refine congrArg (fun F => Finsupp.linearCombination ℚ F z) (funext fun g => ?_)
  exact (hx' g).trans (hx g)

end MathlibExt.HermitianSquares
