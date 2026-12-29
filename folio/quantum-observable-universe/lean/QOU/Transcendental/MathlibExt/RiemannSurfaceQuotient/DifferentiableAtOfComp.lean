/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
import Mathlib.Analysis.Complex.CauchyIntegral

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `differentiableAt_of_comp`

Archimedean step: T3 `differentiableAt_of_comp`
-/

open Filter Topology

namespace RiemannSurfaceQuotient

/-- A function that descends along a holomorphic map with derivative not zero is differentiable. -/
theorem differentiableAt_of_comp {f g T : ℂ → ℂ} {z : ℂ} (hf : AnalyticAt ℂ f z) (hg : DifferentiableAt ℂ g z)
    (hd : deriv f z ≠ 0) (h : T ∘ f =ᶠ[𝓝 z] g) : DifferentiableAt ℂ T (f z) := by
  have h1 : HasStrictDerivAt f (deriv f z) z := (hf.contDiffAt (n := 1)).hasStrictDerivAt one_ne_zero
  have h2 := h1.to_localInverse hd
  set s := h1.localInverse f (deriv f z) z hd
  have h3 : s (f z) = z := HasStrictFDerivAt.localInverse_apply_image _
  have h4 : ∀ᶠ w in 𝓝 (f z), f (s w) = w := HasStrictFDerivAt.eventually_right_inverse _
  have h5 : Tendsto s (𝓝 (f z)) (𝓝 z) := by
    have := h2.hasDerivAt.continuousAt.tendsto
    rwa [h3] at this
  have h6 : DifferentiableAt ℂ (g ∘ s) (f z) :=
    DifferentiableAt.comp _ (h3.symm ▸ hg) h2.hasDerivAt.differentiableAt
  refine h6.congr_of_eventuallyEq ?_
  filter_upwards [h4, h5.eventually h] with w hw hw'
  exact (congrArg T hw).symm.trans hw'

end RiemannSurfaceQuotient
