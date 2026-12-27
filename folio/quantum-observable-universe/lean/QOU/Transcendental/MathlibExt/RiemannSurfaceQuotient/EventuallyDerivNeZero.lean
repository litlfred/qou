/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.CauchyIntegral

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `eventually_deriv_ne_zero`

Archimedean step: T3 `eventually_deriv_ne_zero`
-/

open Filter Topology

namespace RiemannSurfaceQuotient

/-- The derivative of a holomorphic function that is not constant has isolated zeros. -/
theorem eventually_deriv_ne_zero {f : ℂ → ℂ} {z : ℂ} (hf : AnalyticAt ℂ f z) (hc : ¬ ∀ᶠ y in 𝓝 z, f y = f z) :
    ∀ᶠ y in 𝓝[≠] z, deriv f y ≠ 0 := by
  refine hf.deriv.eventually_eq_zero_or_eventually_ne_zero.resolve_left fun h0 => hc ?_
  obtain ⟨r, hr, h1⟩ := Metric.eventually_nhds_iff_ball.1 (h0.and hf.eventually_analyticAt)
  refine Metric.eventually_nhds_iff_ball.2 ⟨r, hr, fun y hy => ?_⟩
  exact Metric.isOpen_ball.is_const_of_deriv_eq_zero (convex_ball z r).isPreconnected
    (fun w hw => (h1 w hw).2.differentiableAt.differentiableWithinAt) (fun w hw => (h1 w hw).1) hy (Metric.mem_ball_self hr)

end RiemannSurfaceQuotient
