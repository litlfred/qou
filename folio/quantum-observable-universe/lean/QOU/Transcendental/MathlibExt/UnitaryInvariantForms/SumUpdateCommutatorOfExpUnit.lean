import QOU.Transcendental.MathlibExt.UnitaryInvariantForms.ExpUnitMulStar

/-!
# Unitary invariant alternating forms, step 4 of 5: `sum_update_commutator_of_expUnit`

The overview is in `QOU.Transcendental.MathlibExt.UnitaryInvariantForms`.

Archimedean step: T3 `HermitianSquares.sum_update_commutator_of_expUnit`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The infinitesimal form of invariance under a one-parameter group of unitary elements. -/
theorem sum_update_commutator_of_expUnit {α : Herm A [⋀^Fin n]→L[ℝ] F} {x : A} (hx : star x = -x)
    (v : Fin n → Herm A)
    (hα : ∀ t, α (fun i => sandwich (expUnit x t : A) (star (expUnit x t : A)) (v i)) = α v) :
    ∑ i, α (Function.update v i (proj A (x * v i - v i * x))) = 0 := by
  let +nondep : NormedAlgebra ℚ A := .restrictScalars ℚ ℝ A
  have hs (t : ℝ) : star (expUnit x t : A) = NormedSpace.exp (t • -x) := by
    change star (NormedSpace.exp (t • x)) = _
    rw [NormedSpace.star_exp, star_smul, star_trivial, hx]
  have h₁ (i : Fin n) : HasDerivAt
      (fun t => sandwich (expUnit x t : A) (star (expUnit x t : A)) (v i))
      (proj A (x * v i - v i * x)) 0 := by
    have he := hasDerivAt_exp_smul_const (𝕂 := ℝ) x (0 : ℝ)
    have he' := hasDerivAt_exp_smul_const (𝕂 := ℝ) (-x) (0 : ℝ)
    rw [zero_smul, NormedSpace.exp_zero, one_mul] at he he'
    have hd := (proj A).hasFDerivAt.comp_hasDerivAt (0 : ℝ) ((he.mul_const (v i : A)).mul he')
    simp only [zero_smul, NormedSpace.exp_zero, one_mul, mul_one, mul_neg, ← sub_eq_add_neg] at hd
    refine hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => ?_)
    beta_reduce
    rw [hs]
    rfl
  have h₂ := HasFDerivAt.comp_hasDerivAt
    (f := fun t i => sandwich (expUnit x t : A) (star (expUnit x t : A)) (v i)) (0 : ℝ)
    (α.toContinuousMultilinearMap.hasFDerivAt _) (hasDerivAt_pi.2 h₁)
  have h₃ : (α.toContinuousMultilinearMap ∘
      fun t i => sandwich (expUnit x t : A) (star (expUnit x t : A)) (v i)) = fun _ => α v := by
    funext t
    exact hα t
  rw [h₃] at h₂
  have h₄ := h₂.unique (hasDerivAt_const (0 : ℝ) (α v))
  have h₅ : (fun i => sandwich (expUnit x 0 : A) (star (expUnit x 0 : A)) (v i)) = v := by
    funext i
    rw [hs, zero_smul, NormedSpace.exp_zero, show (expUnit x 0 : A) = 1 from by
      change NormedSpace.exp ((0 : ℝ) • x) = 1
      rw [zero_smul, NormedSpace.exp_zero]]
    exact (congrArg (fun a => sandwich (1 : A) a (v i)) (star_one A).symm).trans
      (sandwich_one_one (v i))
  beta_reduce at h₄
  rw [h₅, ContinuousMultilinearMap.linearDeriv_apply] at h₄
  exact h₄

end MathlibExt.HermitianSquares
