import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth.HasFDerivAtIntegralUnitInterval

/-!
# Smoothness of integrals over a compact interval that depend on a parameter, step 6 of 8: `contDiffOn_fderivFst`

The overview is in `QOU.Transcendental.MathlibExt.ParametricIntegralSmooth`.

Archimedean step: T3 `contDiffOn_fderivFst`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

section Derivative

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem contDiffOn_fderivFst {W : Set (E × ℝ)} (hW : IsOpen W) {f : E × ℝ → V} {n : ℕ}
    (hf : ContDiffOn ℝ (n + 1) f W) : ContDiffOn ℝ n (fderivFst f) W :=
  (hf.fderiv_of_isOpen hW le_rfl).clm_comp contDiffOn_const

end Derivative

end MathlibExt
