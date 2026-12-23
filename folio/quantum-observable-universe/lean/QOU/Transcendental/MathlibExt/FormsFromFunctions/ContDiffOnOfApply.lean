import QOU.Transcendental.MathlibExt.FormsFromFunctions.ExistsContDiffOnSquares

/-!
# Smooth forms on the cone of Hermitian squares from equivariant functions on the group of units, step 4 of 5: `contDiffOn_of_apply`

The overview is in `QOU.Transcendental.MathlibExt.FormsFromFunctions`.

Archimedean step: T3 `HermitianSquares.contDiffOn_of_apply`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms ManifoldForms
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable [CompleteSpace A]

/-- **A family of alternating maps is smooth if its values are smooth.** -/
theorem contDiffOn_of_apply {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [NormedAddCommGroup X] [NormedSpace ℝ X] {S : Set X}
    {f : X → E [⋀^Fin n]→L[ℝ] F} (hf : ∀ v, ContDiffOn ℝ ∞ (fun x => f x v) S) :
    ContDiffOn ℝ ∞ f S := by
  let b := Module.finBasis ℝ E
  let m (x : Fin n → Fin (Module.finrank ℝ E)) : ContinuousMultilinearMap ℝ (fun _ : Fin n => E) ℝ :=
    (ContinuousMultilinearMap.mkPiAlgebra ℝ (Fin n) ℝ).compContinuousLinearMap fun i =>
      LinearMap.toContinuousLinearMap (b.coord (x i))
  have h₁ : ContDiffOn ℝ ∞ (fun y => ∑ x : Fin n → Fin (Module.finrank ℝ E),
      ContinuousMultilinearMap.smulRightL ℝ (fun _ : Fin n => E) F (m x) (f y fun i => b (x i))) S :=
    ContDiffOn.sum fun x _ => (ContinuousLinearMap.contDiff _).comp_contDiffOn (hf _)
  have h₂ := ((alternatizationL ℝ E F n).contDiff.comp_contDiffOn h₁).const_smul
    ((n.factorial : ℝ)⁻¹)
  refine h₂.congr fun y _ => ?_
  have h := alternatizationL_apply (𝕜 := ℝ) (f y)
  refine Eq.trans ((inv_smul_eq_iff₀ (Nat.cast_ne_zero.2 n.factorial_ne_zero)).2 h).symm
    (congrArg _ (congrArg _ ?_))
  refine ContinuousMultilinearMap.ext fun v => ?_
  have h₃ := DFunLike.congr_fun (MultilinearValues.ext_values b (f y).toMultilinearMap) v
  refine h₃.symm.trans ((MultilinearValues.ext_apply b _ v).trans ?_)
  rw [ContinuousMultilinearMap.sum_apply]
  rfl

end MathlibExt.HermitianSquares
