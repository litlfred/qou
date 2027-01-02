/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.FinitePoles

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `exists_const`

Archimedean step: T3 `exists_const`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **A meromorphic function without poles on a compact connected Riemann surface is constant.** -/
theorem exists_const [CompactSpace X] [ConnectedSpace X] [IsManifold 𝓘(ℂ) 1 X] {f : X → ℂ} (hf : ∀ p, MeroAt f p)
    (h0 : ∀ p, 0 ≤ orderAt f p) : ∃ c : ℂ, ∀ p, f =ᶠ[𝓝[≠] p] fun _ => c := by
  have hnb := punctured_neBot (X := X)
  choose F hF using fun p => (orderAt_nonneg (hf p)).1 (h0 p)
  have h1 : ∀ p, F =ᶠ[𝓝[≠] p] f := fun p => (eventually_continuousAt (hf p)).mono fun q hq =>
    tendsto_nhds_unique (hF q) (hq.tendsto.mono_left nhdsWithin_le_nhds)
  have h2 : ∀ p, ContinuousAt F p := fun p =>
    continuousWithinAt_compl_self.1 ((hF p).congr' (h1 p).symm)
  have h3 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) F := fun p => by
    refine (mdifferentiableAt_iff _ _).2 ⟨h2 p, ?_⟩
    have h4 : MeromorphicAt (coordFun p F) (chartAt ℂ p p) := (hf p).congr (h1 p).symm
    have h5 : ContinuousAt (coordFun p F) (chartAt ℂ p p) := by
      refine ContinuousAt.comp ?_ ((chartAt ℂ p).continuousAt_symm (mem_chart_target ℂ p))
      rw [(chartAt ℂ p).left_inv (mem_chart_source ℂ p)]
      exact h2 p
    simpa [coordFun] using (h4.analyticAt h5).differentiableAt.differentiableWithinAt
  obtain ⟨c, hc⟩ := h3.exists_eq_const_of_compactSpace
  exact ⟨c, fun p => (h1 p).symm.trans (.of_forall fun x => congrFun hc x)⟩

end RiemannSurfaceField
