import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The second Taylor coefficient of a product

One step of `PowerStateIntegral.lean`.

The Leibniz rule.

Archimedean step: T3 coef2_mul
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The coefficient of `s²` in a product of two analytic functions. -/
theorem coef2_mul {f g : ℂ → ℂ} (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0) :
    coef2 (fun s => f s * g s) = coef2 f * g 0 + deriv f 0 * deriv g 0 + f 0 * coef2 g := by
  have h1 : deriv (fun s => f s * g s) =ᶠ[𝓝 0] fun s => deriv f s * g s + f s * deriv g s := by
    filter_upwards [hf.eventually_analyticAt, hg.eventually_analyticAt] with s h1 h2
    exact deriv_fun_mul h1.differentiableAt h2.differentiableAt
  have h2 := ((hf.deriv.differentiableAt.hasDerivAt.fun_mul hg.differentiableAt.hasDerivAt).fun_add
    (hf.differentiableAt.hasDerivAt.fun_mul hg.deriv.differentiableAt.hasDerivAt)).deriv
  rw [coef2, h1.deriv_eq, h2, coef2, coef2]
  ring

end Complex.Faddeev
