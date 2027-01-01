import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The second Taylor coefficient is linear

One step of `PowerStateIntegral.lean`.

The derivative is linear.

Archimedean step: T3 coef2_add_mul
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The coefficient of `s²` is linear. -/
theorem coef2_add_mul {f g : ℂ → ℂ} (c : ℂ) (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0) :
    coef2 (fun s => f s + c * g s) = coef2 f + c * coef2 g := by
  have e : deriv (fun s => f s + c * g s) =ᶠ[𝓝 0] fun s => deriv f s + c * deriv g s := by
    filter_upwards [hf.eventually_analyticAt, hg.eventually_analyticAt] with s h1 h2
    exact (h1.differentiableAt.hasDerivAt.fun_add (h2.differentiableAt.hasDerivAt.const_mul c)).deriv
  rw [coef2, e.deriv_eq, (hf.deriv.differentiableAt.hasDerivAt.fun_add
    (hg.deriv.differentiableAt.hasDerivAt.const_mul c)).deriv, coef2, coef2]
  ring

end Complex.Faddeev
