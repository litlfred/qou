import QOU.Transcendental.MathlibExt.UnitaryInvariantForms.IsotropyInvariantsIff

/-!
# Unitary invariant alternating forms, step 2 of 5: `continuous_of_multilinear`

The overview is in `QOU.Transcendental.MathlibExt.UnitaryInvariantForms`.

Archimedean step: T3 `HermitianSquares.continuous_of_multilinear`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- A multilinear map on a finite-dimensional space is continuous. -/
theorem continuous_of_multilinear {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] (f : MultilinearMap ℝ (fun _ : Fin n => E) F) : Continuous f := by
  let b := Module.finBasis ℝ E
  have h : (f : (Fin n → E) → F) = fun v => ∑ r : Fin n → Fin (Module.finrank ℝ E),
      (∏ i, b.repr (v i) (r i)) • f fun i => b (r i) := by
    funext v
    conv_lhs => rw [show v = fun i => ∑ j, b.repr (v i) j • b j from
      funext fun i => (b.sum_repr (v i)).symm]
    rw [f.map_sum]
    exact Finset.sum_congr rfl fun r _ => f.map_smul_univ _ _
  rw [h]
  refine continuous_finset_sum _ fun r _ => Continuous.smul ?_ continuous_const
  refine continuous_finset_prod _ fun i _ => ?_
  exact (LinearMap.continuous_of_finiteDimensional
    ((Finsupp.lapply (r i)).comp b.repr.toLinearMap)).comp (continuous_apply i)

end MathlibExt.HermitianSquares
