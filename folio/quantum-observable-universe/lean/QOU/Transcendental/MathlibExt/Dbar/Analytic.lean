import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Conformal
import QOU.Transcendental.MathlibExt.Dbar.CauchyKernel

/-!
# Solutions of the Cauchy–Riemann equation are the holomorphic functions

A function that is real differentiable near `z` is holomorphic near `z` if and only if `dbar f = 0`
near `z`.

Archimedean step: T3 analyticAt_iff_dbar_eq_zero

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Filter Topology Complex

namespace MathlibExt.Dbar

/-- **Cauchy–Riemann.** `f` is analytic at `z` iff it is real differentiable with `dbar f = 0`
near `z`. -/
theorem analyticAt_iff_dbar_eq_zero {f : ℂ → ℂ} {z : ℂ} :
    AnalyticAt ℂ f z ↔ ∀ᶠ w in 𝓝 z, DifferentiableAt ℝ f w ∧ dbar f w = 0 := by
  rw [Complex.analyticAt_iff_eventually_differentiableAt]
  refine eventually_congr (Eventually.of_forall fun w => ?_)
  rw [differentiableAt_complex_iff_differentiableAt_real]
  refine and_congr_right fun _ => ?_
  rw [dbar, smul_eq_mul]
  constructor <;> intro h
  · rw [h]; linear_combination fderiv ℝ f w 1 * I_sq
  · linear_combination -I * h + fderiv ℝ f w I * I_sq

end MathlibExt.Dbar
