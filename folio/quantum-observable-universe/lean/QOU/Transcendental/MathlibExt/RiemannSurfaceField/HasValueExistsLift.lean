/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HasValueUnique

set_option autoImplicit false

/-!
# Values of meromorphic functions: `HasValue.exists_lift`

Archimedean step: T3 `HasValue.exists_lift`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section value

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

/-- Near a point where it has a value, a meromorphic function has values, and they form a holomorphic function. -/
theorem HasValue.exists_lift {p : X} {g : MeroFun X} {c : ℂ} (hc : HasValue p g c) :
    ∃ S : X → ℂ, S p = c ∧ AnalyticAt ℂ (coordFun p S) (chartAt ℂ p p) ∧ ∀ᶠ x in 𝓝 p, HasValue x g (S x) := by
  obtain ⟨f, hf, rfl⟩ := g.exists_ofMap
  have ht := hasValue_ofMap.1 hc
  have hnb := punctured_neBot (X := X)
  let S : X → ℂ := fun x => limUnder (𝓝[≠] x) f
  have hp : S p = c := ht.limUnder_eq
  have hS : S =ᶠ[𝓝[≠] p] f := (eventually_continuousAt (hf p)).mono fun x hx =>
    (hx.tendsto.mono_left nhdsWithin_le_nhds).limUnder_eq
  have hcont : ContinuousAt S p := continuousWithinAt_compl_self.1 (by
    rw [ContinuousWithinAt, hp]
    exact ht.congr' hS.symm)
  refine ⟨S, hp, MeromorphicAt.analyticAt ((hf p).congr hS.symm) ?_, ?_⟩
  · refine ContinuousAt.comp ?_ ((chartAt ℂ p).continuousAt_symm (mem_chart_target ℂ p))
    rw [(chartAt ℂ p).left_inv (mem_chart_source ℂ p)]
    exact hcont
  · filter_upwards [eventually_nhdsWithin_iff.1 (eventually_continuousAt (hf p))] with x hx
    by_cases e : x = p
    · rw [e, hp]; exact hc
    · have h1 := (hx e).tendsto.mono_left (nhdsWithin_le_nhds (s := {x}ᶜ))
      rw [show S x = f x from h1.limUnder_eq]
      exact hasValue_ofMap.2 h1

end value

end RiemannSurfaceField
