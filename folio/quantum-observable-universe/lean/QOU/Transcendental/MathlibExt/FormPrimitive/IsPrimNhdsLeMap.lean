/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Complex.OpenMapping
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift

/-!
# A primitive takes all values near its value at a point, unless the form is zero near the point

Archimedean step: T3 `IsPrim.nhds_le_map`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X] {Λ :
    AddSubgroup ℂ}
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {u : X → ℂ}

/-- A primitive takes all values near its value at a point, unless the form is zero near the point.
-/
theorem IsPrim.nhds_le_map {W : X → ℂ} {p : X} (h : IsPrim ω W p) (hω : ∃ᶠ x in 𝓝 p, ω x ≠ 0) :
    𝓝 (W p) ≤ map W (𝓝 p) := by
  set c := chartAt ℂ p with hc
  have hp : p ∈ c.source := mem_chart_source ℂ p
  have hs : Tendsto c.symm (𝓝 (c p)) (𝓝 p) := by
    have := (c.continuousAt_symm (c.map_source hp)).tendsto
    rwa [c.left_inv hp] at this
  have han : AnalyticAt ℂ (fun z => W (c.symm z)) (c p) := by
    refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
    filter_upwards [hs.eventually h, c.open_target.mem_nhds (c.map_source hp)] with z h1 h2
    have h3 := ((mdifferentiable_chart (I := 𝓘(ℂ)) p).mdifferentiableAt_symm h2).hasMFDerivAt
    exact (h1.comp z h3).hasFDerivAt.differentiableAt
  rcases han.eventually_constant_or_nhds_le_map_nhds with h1 | h1
  · refine absurd ?_ hω
    have h2 : ∀ᶠ x in 𝓝 p, W x = W (c.symm (c p)) := by
      filter_upwards [(c.continuousAt hp).eventually h1, c.open_source.mem_nhds hp] with x hx hx'
      rwa [c.left_inv hx'] at hx
    filter_upwards [h2.eventually_nhds, h] with x hx hx'
    rw [not_not]
    have h3 : HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) W x (0 : TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) :=
      (hasMFDerivAt_const (W (c.symm (c p))) x).congr_of_eventuallyEq hx
    exact hasMFDerivAt_unique hx' h3
  · rw [c.left_inv hp] at h1
    exact (h1.trans (Filter.map_map (m := c.symm) (m' := W)).symm.le).trans (Filter.map_mono hs)

end MathlibExt.FormPrimitive
