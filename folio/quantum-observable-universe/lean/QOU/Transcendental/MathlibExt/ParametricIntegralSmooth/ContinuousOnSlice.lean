import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth.AestronglyMeasurableUIoc

/-!
# Smoothness of integrals over a compact interval that depend on a parameter, step 3 of 8: `continuousOn_slice`

The overview is in `QOU.Transcendental.MathlibExt.ParametricIntegralSmooth`.

Archimedean step: T3 `continuousOn_slice`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

section Derivative

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The derivative of `f(x, t)` in the variable `x`. -/
noncomputable def fderivFst (f : E × ℝ → V) (p : E × ℝ) : E →L[ℝ] V :=
  (fderiv ℝ f p).comp (ContinuousLinearMap.inl ℝ E ℝ)

omit [NormedSpace ℝ E] [NormedSpace ℝ V] in
theorem continuousOn_slice {W : Set (E × ℝ)} {g : E × ℝ → V} (hg : ContinuousOn g W) {x : E}
    (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) : ContinuousOn (fun t => g (x, t)) (Icc 0 1) :=
  hg.comp (Continuous.prodMk_right x).continuousOn hx

end Derivative

end MathlibExt
