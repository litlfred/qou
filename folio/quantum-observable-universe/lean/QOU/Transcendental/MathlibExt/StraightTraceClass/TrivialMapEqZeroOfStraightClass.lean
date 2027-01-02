import QOU.Transcendental.MathlibExt.StraightTraceClass.TraceStraightProd

/-!
# The straight classes of the standard trace forms, step 8 of 9: `trivialMap_eq_zero_of_straightClass`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.trivialMap_eq_zero_of_straightClass`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- **A form with zero linear form has zero class**, for a discrete group. -/
theorem trivialMap_eq_zero_of_straightClass [DecidableEq Γ] (hA : Convex ℝ (squares A)) (hs : StarConvex ℝ 1 (squares A)) (f : Γ →* Aˣ)
    (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite) {p : ℕ}
    (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) (p + 1) 1) (h : straightClass hA f β = 0) :
    trivialMap f hf hs (p + 1) β = 0 := by
  have : Module.Injective ℚ ℝ := Module.injective_of_isSemisimpleRing ℚ ℝ
  obtain ⟨b, hb, hb'⟩ := exists_coboundary (isCocycle_straight hA f (orbitPt f) (orbitPt_smul f) β univ) h
  refine (LinearEquiv.map_eq_zero_iff ((groupCohomology.functor ℝ Γ (p + 1)).mapIso
    (coeffRepOneIso (F := ℝ) f)).toLinearEquiv).2 ((unitaryInvariantsMap_eq_zero_iff f hf hs p β).2 ?_)
  have h₂ (g : Γ) (γ : Fin (p + 1) → Γ) : b (List.ofFn fun i => g * γ i) = b (List.ofFn γ) := by
    refine Eq.trans ?_ (hb g (List.ofFn γ) List.length_ofFn)
    rw [List.map_ofFn]; rfl
  have h₃ (γ : Fin (p + 2) → Γ) : simplexIntegral hA (p + 1) (orbitPt f ∘ γ) (invForm β) =
      ∑ i : Fin (p + 2), (-1 : ℤ) ^ (i : ℕ) • b (List.ofFn (i.removeNth γ)) := by
    have h₁ := hb' (List.ofFn γ) List.length_ofFn
    rw [List.map_ofFn] at h₁
    exact (listIntegral_ofFn _ _ _ _).symm.trans <| h₁.trans (value_bdryList_ofFn (k := ℚ) b γ)
  obtain ⟨ξ, hξ, hξ'⟩ := (cutoff f hf).exists_invariant_primitive ((1 : Aˣ →* (ℝ →L[ℝ] ℝ)).comp f) hA
    (fun g => sandwich (f g : A) (star (f g : A))) (fun _ => rfl) (orbitPt f)
    (fun g γ => congrArg Subtype.val (orbitPt_smul f g γ)) p (invForm β) (d_invForm β)
    ((action A).mem_invariants_comap _ f ((invariantForms (p + 1)).symm β).2) (fun γ => b (List.ofFn γ)) h₂ h₃
  exact ⟨ξ, hξ, hξ'.symm⟩

end MathlibExt.HermitianSquares
