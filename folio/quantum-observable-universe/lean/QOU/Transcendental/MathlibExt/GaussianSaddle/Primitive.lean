import Mathlib.Analysis.Complex.HasPrimitives

/-!
# `GaussianSaddle`: an entire function has a primitive

One step of `QOU.Transcendental.MathlibExt.GaussianSaddle`; the overview is in that file.

Archimedean step: T3 exists_primitive
-/

namespace GaussianSaddle

open Filter Topology MeasureTheory Set Complex

/-- An entire function has a primitive: its wedge integral from `0`. -/
theorem exists_primitive {f : ℂ → ℂ} (hf : Differentiable ℂ f) :
    ∃ F : ℂ → ℂ, ∀ z, HasDerivAt F (f z) z := by
  refine ⟨fun z => wedgeIntegral 0 z f, fun z => ?_⟩
  have hz : z ∈ Metric.ball (0 : ℂ) (‖z‖ + 1) := by simp
  exact (hf.differentiableOn.isConservativeOn).hasDerivAt_wedgeIntegral hf.continuous.continuousOn hz

end GaussianSaddle
