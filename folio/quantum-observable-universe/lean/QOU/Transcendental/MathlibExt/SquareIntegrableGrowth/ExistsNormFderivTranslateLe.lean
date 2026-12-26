import QOU.Transcendental.MathlibExt.SquareIntegrableGrowth.FderivTranslatePullUnit

/-!
# Forms of controlled growth on the cone are square-integrable, step 3 of 7: `exists_norm_fderiv_translate_le`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableGrowth`.

Archimedean step: T3 `SquareIntegrableForms.exists_norm_fderiv_translate_le`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares InvariantDerivative
  SmoothVectors ManifoldForms
open scoped Topology ContDiff ENNReal NNReal

section Bounds

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The derivatives of the components at `1` are bounded by the form and its first derivative. -/
theorem exists_norm_fderiv_translate_le (v : Fin n → Herm A) (x : A) : ∃ C, 0 ≤ C ∧
    ∀ η : smoothForms E (cone A) n, ‖fderiv ℝ (translate η.1 v) 1 x‖ ≤
      C * (‖η.1 1‖ + ‖fderiv ℝ η.1 1‖) := by
  let a := ‖sandwichDeriv A 1 x‖ * ∏ i, ‖v i‖
  let b := ∑ j, ∏ i, ‖Function.update v j (sandwichDeriv A (v j) x) i‖
  have ha : 0 ≤ a := by positivity
  have hb : 0 ≤ b := by positivity
  refine ⟨a + b, add_nonneg ha hb, fun η => ?_⟩
  have h₀ : DifferentiableAt ℝ η.1 1 :=
    (η.2.1.contDiffAt ((cone A).isOpen.mem_nhds one_mem_squares)).differentiableAt (by simp)
  obtain ⟨D, hD, h⟩ := hasFDerivAt_pullback_apply (L := fun c : A => sandwich c (star c)) h₀
    hasFDerivAt_sandwich sandwich_one_eq v
  have h₁ : fderiv ℝ (translate η.1 v) 1 = D := HasFDerivAt.fderiv hD
  rw [h₁, h]
  have h₂ : ‖fderiv ℝ η.1 1 (sandwichDeriv A 1 x) v‖ ≤ a * ‖fderiv ℝ η.1 1‖ := by
    refine (ContinuousAlternatingMap.le_opNorm _ _).trans ?_
    refine (mul_le_mul_of_nonneg_right (ContinuousLinearMap.le_opNorm _ _)
      (Finset.prod_nonneg fun _ _ => norm_nonneg _)).trans_eq ?_
    ring
  have h₃ : ‖∑ j, η.1 1 (Function.update v j (sandwichDeriv A (v j) x))‖ ≤ b * ‖η.1 1‖ := by
    refine (norm_sum_le _ _).trans ?_
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun j _ => (ContinuousAlternatingMap.le_opNorm _ _).trans_eq ?_
    rw [mul_comm]
  refine (norm_add_le _ _).trans ((add_le_add h₂ h₃).trans ?_)
  nlinarith [mul_nonneg ha (norm_nonneg (η.1 1)), mul_nonneg hb (norm_nonneg (fderiv ℝ η.1 1))]

end Bounds

end MathlibExt.SquareIntegrableForms
