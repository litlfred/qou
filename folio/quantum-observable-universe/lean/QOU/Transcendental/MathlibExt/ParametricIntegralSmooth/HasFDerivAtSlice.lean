import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth.ContinuousOnSlice

/-!
# Smoothness of integrals over a compact interval that depend on a parameter, step 4 of 8: `hasFDerivAt_slice`

The overview is in `QOU.Transcendental.MathlibExt.ParametricIntegralSmooth`.

Archimedean step: T3 `hasFDerivAt_slice`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

section Derivative

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem hasFDerivAt_slice {W : Set (E × ℝ)} (hW : IsOpen W) {f : E × ℝ → V}
    (hf : ContDiffOn ℝ 1 f W) {x : E} {t : ℝ} (hx : (x, t) ∈ W) :
    HasFDerivAt (fun y => f (y, t)) (fderivFst f (x, t)) x := by
  have h : HasFDerivAt f (fderiv ℝ f (x, t)) (x, t) :=
    ((hf.differentiableOn (by simp)).differentiableAt (hW.mem_nhds hx)).hasFDerivAt
  exact h.comp x (hasFDerivAt_prodMk_left x t)

end Derivative

end MathlibExt
