import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# Cutting a field off outside a ball
-/

open Set Metric
open scoped NNReal

namespace QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The field `F` cut off outside the ball of radius `R + 1`: unchanged on the ball of
radius `R`, and everywhere a non-negative multiple of `F`. -/
lemma exists_cutoff {F : E → E} (hF : ContDiff ℝ 1 F) {R : ℝ} (hR : 0 < R) :
    ∃ G : E → E, (∃ K : ℝ≥0, LipschitzWith K G) ∧ (∃ L : ℝ≥0, ∀ x, ‖G x‖ ≤ L) ∧
      (∀ x, ‖x‖ ≤ R → G x = F x) ∧ ∀ x, ∃ c : ℝ, 0 ≤ c ∧ G x = c • F x := by
  let f : ContDiffBump (0 : E) := ⟨R, R + 1, hR, by linarith⟩
  have hc : HasCompactSupport (fun x => f x • F x) := f.hasCompactSupport.smul_right
  have hd : ContDiff ℝ 1 (fun x => f x • F x) := f.contDiff.smul hF
  refine ⟨fun x => f x • F x, hd.lipschitzWith_of_hasCompactSupport hc one_ne_zero, ?_, ?_,
    fun x => ⟨f x, f.nonneg, rfl⟩⟩
  · obtain ⟨C, hC⟩ := hc.exists_bound_of_continuous hd.continuous
    exact ⟨⟨max C 0, le_max_right _ _⟩, fun x => (hC x).trans (le_max_left _ _)⟩
  · intro x hx
    have : f x = 1 := f.one_of_mem_closedBall (by simpa [f] using hx)
    simp [this]

end QOU.FluidDynamics.FiniteRankFlow
