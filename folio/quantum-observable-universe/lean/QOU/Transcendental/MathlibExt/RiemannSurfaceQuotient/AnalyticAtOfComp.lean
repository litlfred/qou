/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.DifferentiableAtOfComp
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.EventuallyDerivNeZero
import Mathlib.Analysis.Complex.OpenMapping
import Mathlib.Analysis.Complex.RemovableSingularity

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `analyticAt_of_comp`

Archimedean step: T3 `analyticAt_of_comp`
-/

open Filter Topology

namespace RiemannSurfaceQuotient

/-- **A function that descends along a holomorphic map is holomorphic.** Let `f` and `g` be holomorphic at `z`, and `f` not constant.
If `T (f y) = g y` near `z`, then `T` is holomorphic at `f z`. -/
theorem analyticAt_of_comp {f g T : ℂ → ℂ} {z : ℂ} (hf : AnalyticAt ℂ f z) (hg : AnalyticAt ℂ g z)
    (hc : ¬ ∀ᶠ y in 𝓝 z, f y = f z) (h : T ∘ f =ᶠ[𝓝 z] g) : AnalyticAt ℂ T (f z) := by
  have hopen := hf.eventually_constant_or_nhds_le_map_nhds.resolve_left hc
  have hT : ContinuousAt T (f z) := by
    have h1 : Tendsto (T ∘ f) (𝓝 z) (𝓝 (T (f z))) :=
      (hg.continuousAt.congr h.symm).tendsto
    exact (tendsto_map'_iff.2 h1).mono_left hopen
  refine Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt ?_ hT
  rw [eventually_nhdsWithin_iff]
  refine hopen (mem_map.2 ?_)
  have h2 := eventually_nhdsWithin_iff.1 (eventually_deriv_ne_zero hf hc)
  filter_upwards [h2, hf.eventually_analyticAt, hg.eventually_analyticAt, h.eventually_nhds] with y h3 h4 h5 h6 hy
  exact differentiableAt_of_comp h4 h5.differentiableAt (h3 fun e => hy (e ▸ rfl)) h6

end RiemannSurfaceQuotient
