import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# Taylor coefficients after scaling the variable

One step of `PowerStateIntegral.lean`.

The chain rule.

Archimedean step: T3 coef2_comp_mul
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The Taylor coefficients of `f (c s)`. -/
theorem coef2_comp_mul {f : ℂ → ℂ} (c : ℂ) (hf : AnalyticAt ℂ f 0) :
    AnalyticAt ℂ (fun s => f (c * s)) 0 ∧ deriv (fun s => f (c * s)) 0 = c * deriv f 0 ∧
      coef2 (fun s => f (c * s)) = c ^ 2 * coef2 f := by
  have d : ∀ s : ℂ, HasDerivAt (fun s => c * s) c s := fun s => by simpa using (hasDerivAt_id s).const_mul c
  have a : ∀ {g : ℂ → ℂ}, AnalyticAt ℂ g 0 → AnalyticAt ℂ (fun s => g (c * s)) 0 := fun h =>
    AnalyticAt.fun_comp (by simpa using h) (analyticAt_const.fun_mul analyticAt_id)
  have t : Tendsto (fun s : ℂ => c * s) (𝓝 0) (𝓝 0) := by
    have : ContinuousAt (fun s : ℂ => c * s) 0 := by fun_prop
    simpa [ContinuousAt] using this
  have e : deriv (fun s => f (c * s)) =ᶠ[𝓝 0] fun s => deriv f (c * s) * c := by
    filter_upwards [t.eventually hf.eventually_analyticAt] with s hs
    exact (hs.differentiableAt.hasDerivAt.comp s (d s)).deriv
  refine ⟨a hf, ?_, ?_⟩
  · rw [e.self_of_nhds]
    simp only [mul_zero]
    exact mul_comm _ _
  · have h : HasDerivAt (deriv f) (deriv (deriv f) 0) (c * 0) := by
      rw [mul_zero]; exact hf.deriv.differentiableAt.hasDerivAt
    have h' : HasDerivAt (fun s => deriv f (c * s) * c) (deriv (deriv f) 0 * c * c) 0 :=
      (h.comp (0 : ℂ) (d 0)).mul_const c
    rw [coef2, e.deriv_eq, h'.deriv, coef2]
    ring

end Complex.Faddeev
