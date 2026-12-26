import QOU.Transcendental.MathlibExt.BasicInvariants.InvariantFormsSymmApplyOne

/-!
# The comparison theorem in terms of group cohomology

An alternating form on the self-adjoint elements is basic if it is fixed by the unitary group and
has no component along the homotheties.  The comparison theorem for the invariant forms on the
cone says that the map from the basic forms to the cohomology of the discrete group is bijective.

* `HermitianSquares.basicInvariants`: the basic alternating forms.
* `HermitianSquares.basicMap`: their map to group cohomology.
* `HermitianSquares.basicMap_bijective`: it is bijective when the comparison theorem holds.

Archimedean step: T3 `HermitianSquares.basicMap_bijective`
-/

namespace MathlibExt

open Set TopologicalSpace CategoryTheory HomologicalComplex

namespace HermitianSquares

open SmoothForms SquareIntegrableForms

variable {Γ A : Type} [Group Γ] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable [CompleteSpace F] (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A))

/-- The map from the basic alternating forms to group cohomology. -/
noncomputable def basicMap (q : ℕ) : basicInvariants A F q →ₗ[ℝ]
    groupCohomology (coeffRep ((1 : Aˣ →* (F →L[ℝ] F)).comp f)) (q + 1) :=
  unitaryInvariantsMap f hf hA (q + 1) ∘ₗ (basicInvariants A F q).subtype

theorem basicMap_bijective {F : Type} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [CompleteSpace F] {q : ℕ} (h : FormsComparison F f q) :
    Function.Bijective (basicMap (F := F) f hf hA q) := by
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun α hα => ?_
    obtain ⟨ζ, hζ, hd⟩ := (unitaryInvariantsMap_eq_zero_iff f hf hA q α.1).1 hα
    have h₀ := h.2 _ ((invariantForms (q + 1)).symm α.1).2 (fun w => by
      rw [invariantForms_symm_apply_one]
      exact α.2 w) ζ hζ hd.symm
    exact Subtype.ext ((invariantForms (q + 1)).symm.map_eq_zero_iff.1 (Subtype.ext h₀))
  · intro c
    let e := (coneIso f hf hA ((1 : Aˣ →* (F →L[ℝ] F)).comp f) (q + 1)).toLinearEquiv
    obtain ⟨ω, hω, hd, hc⟩ := ((action A).comap f).exists_closed_form
      ((1 : Aˣ →* (F →L[ℝ] F)).comp f) (e.symm c)
    obtain ⟨τ, hτ, hb, ζ, hζ, hs⟩ := h.1 ω hd hω
    refine ⟨⟨invariantForms (q + 1) ⟨τ, hτ⟩, hb⟩, ?_⟩
    refine (congrArg e ?_).trans (e.apply_symm_apply c)
    refine Eq.trans ?_ (((action A).closedClass_eq_invariantClass 1 f
      (fun _ => d_eq_zero_of_invariant) hω hd ⟨τ, hτ⟩ ⟨ζ, hζ⟩ hs).symm.trans hc)
    exact congrArg ((action A).invariantClass 1 f fun _ => d_eq_zero_of_invariant)
      ((invariantForms (q + 1)).symm_apply_apply ⟨τ, hτ⟩)

end HermitianSquares

end MathlibExt
