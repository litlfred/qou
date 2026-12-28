import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Mul

/-!
# A triple zero has no second Taylor coefficient

One step of `PowerStateIntegral.lean`.

Twice the Leibniz rule.

Archimedean step: T3 coef2_cube_mul
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- If `f(0) = 0` then `f³ g` has no term in `s²`. -/
theorem coef2_cube_mul {f g : ℂ → ℂ} (hf : AnalyticAt ℂ f 0) (hg : AnalyticAt ℂ g 0) (h0 : f 0 = 0) :
    coef2 (fun s => f s ^ 3 * g s) = 0 := by
  have e : (fun s => f s ^ 3 * g s) = fun s => f s * (f s * (f s * g s)) := by ext s; ring
  have d : deriv (fun s => f s * (f s * g s)) 0 = 0 := by
    rw [deriv_fun_mul hf.differentiableAt (hf.fun_mul hg).differentiableAt,
      deriv_fun_mul hf.differentiableAt hg.differentiableAt, h0]
    ring
  rw [e, coef2_mul hf (hf.fun_mul (hf.fun_mul hg)), d, h0]
  ring

end Complex.Faddeev
