import QOU.Transcendental.MathlibExt.HarmonicInvariance.FormsRhoEqOfTranslate

/-!
# Forms that are invariant under the identity component, step 2 of 4: `expUnit_mem_connectedComponent`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicInvariance`.

Archimedean step: T3 `HermitianSquares.expUnit_mem_connectedComponent`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms SmoothVectors LieCohomology
open scoped Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

omit [StarRing A] [StarModule ℝ A] [ContinuousStar A] in
/-- The one-parameter groups are in the connected component of `1`. -/
theorem expUnit_mem_connectedComponent (x : A) (t : ℝ) :
    expUnit x t ∈ connectedComponent (1 : Aˣ) := by
  let +nondep : NormedAlgebra ℚ A := .restrictScalars ℚ ℝ A
  have h₀ (x : A) : Continuous fun t : ℝ => NormedSpace.exp (t • x) :=
    NormedSpace.exp_continuous.comp (continuous_id.smul continuous_const)
  have h : Continuous fun t : ℝ => expUnit x t := Units.continuous_iff.2 ⟨h₀ x, by
    refine (h₀ (-x)).congr fun t => ?_
    rw [smul_neg]
    rfl⟩
  have h₁ : expUnit x 0 = 1 := Units.ext (by
    change NormedSpace.exp ((0 : ℝ) • x) = 1
    rw [zero_smul, NormedSpace.exp_zero])
  exact (isPreconnected_range h).subset_connectedComponent ⟨0, h₁⟩ ⟨t, rfl⟩

end MathlibExt.HermitianSquares
